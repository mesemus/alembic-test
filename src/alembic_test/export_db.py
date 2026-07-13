import csv
import datetime
from dataclasses import dataclass
import json
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
from time import sleep

import click

from .db_signature import create_db_signature
from .shared import (
    Dependency,
    apply_versions_before_date,
    check_alembic_consistency,
    dump_alembic_version_table,
    dump_database,
    get_output_dir,
    get_versions_before_date,
    init_database,
    load_dependencies,
    month_range,
    print_step,
    recreate_docker_compose,
    relock_pipfile_and_install,
    restore_backup,
    run_invenio_cli_install,
    run_update_before_migration,
    save_dependencies_csv,
)

@click.command("single")
@click.option("--installation-date", "installation_date_str")
@click.option("--install-via-alembic/--no-alembic")
@click.option("--update-before-migration/--no-update")
def single_export(installation_date_str: str | None, install_via_alembic: bool, update_before_migration: bool) -> None:
    if installation_date_str is None:
        installation_date_str = datetime.date.today().isoformat()
    installation_date = datetime.date.fromisoformat(installation_date_str)
    output_dir = get_output_dir(Path.cwd() / "exports", installation_date, install_via_alembic, update_before_migration)
    output_file_name = output_dir / "dump_v13.sql"
    initial_dependencies_path = output_dir / "latest_v13_dependencies.csv"
    dependencies_before_date_path = output_dir / "install_date_v13_dependencies.csv"


    click.secho(
        'This command expects that a repository called "tt" is generated in the current directory.\n'
        "To generate it, run:\n"
        "    invenio-cli init -c v13.0"
    )

    print_step("1. Restore backup Pipfile")
    restore_backup()

    print_step("2. List the installed packages")
    if initial_dependencies_path.exists():
        click.secho("Restoring initial dependencies...", fg="green")
        dependencies = list(
            Dependency(name=row["name"], version=row["version"])
            for row in csv.DictReader(initial_dependencies_path.open())
        )
    else:
        relock_pipfile_and_install()
        dependencies = load_dependencies()
        save_dependencies_csv(dependencies, initial_dependencies_path)

    print_step("3. Find out which versions were available before the installation date")
    if dependencies_before_date_path.exists():
        click.secho("Restoring dependencies before date...", fg="green")
        dependencies_before_date = list(
            Dependency(name=row["name"], version=row["version"])
            for row in csv.DictReader(dependencies_before_date_path.open())
        )
    else:
        dependencies_before_date = get_versions_before_date(dependencies, installation_date)
        save_dependencies_csv(dependencies_before_date, dependencies_before_date_path)

    print_step("4. Add these versions to the Pipfile, lock and install again")
    apply_versions_before_date(dependencies_before_date)
    run_invenio_cli_install()

    print_step("5. Drop and re-create docker compose")
    recreate_docker_compose()
    sleep(15)

    print_step("6. Initialize the v13 database")
    stamp_applied = init_database(install_via_alembic)
    dump_database(output_dir / "dump_v13_initial.sql")
    dump_alembic_version_table(output_dir / "alembic_v13_initial.txt")

    if update_before_migration:
        print_step("7. Update to the latest v13 before migration")
        run_update_before_migration()
    dump_alembic_version_table(output_dir / "alembic_v13_after_update.txt")

    print_step(f"8. Dump the database to {output_file_name}")
    dump_database(output_file_name)

    print_step("9. Check alembic consistency between sources and database")
    alembic_diff_count = check_alembic_consistency(output_dir)

    print_step("10. Dump the database structure signature")
    db_signature = create_db_signature(host="localhost", port=5432, user="tt", password="tt", database="tt")
    (output_dir / "db_structure_v13.json").write_text(json.dumps(db_signature, indent=2, sort_keys=True))

    (output_dir / "export_info.json").write_text(json.dumps({
        "installation_date": installation_date.isoformat(),
        "install_via_alembic": install_via_alembic,
        "update_before_migration": update_before_migration,
        "stamp_applied": stamp_applied,
        "alembic_diff_count": alembic_diff_count,
    }, indent=2))


@dataclass
class ExportResult:
    exit_code: int
    alembic_diff_count: int = 0
    alembic_missing: bool = False

    @property
    def succeeded(self) -> bool:
        return self.exit_code == 0

def load_matrix_results(stats_path: Path) -> dict[str, ExportResult]:
    results: dict[str, ExportResult] = {}
    if not stats_path.exists():
        return results
    with stats_path.open("r", newline="") as stats_file:
        for row in csv.DictReader(stats_file):
            results[row["export_dir"]] = ExportResult(
                exit_code=int(row["exit_code"]),
                alembic_diff_count=int(row.get("alembic diff") or 0),
                alembic_missing=row.get("alembic missing") == "True",
            )
    return results

def write_matrix_results(stats_path: Path, results: dict[str, ExportResult]) -> None:
    tmp_path = stats_path.with_suffix(".csv.tmp")
    with tmp_path.open("w", newline="") as stats_file:
        writer = csv.writer(stats_file)
        writer.writerow(["export_dir", "exit_code", "alembic diff", "alembic missing"])
        for export_dir, result in sorted(results.items()):
            writer.writerow([export_dir, result.exit_code, result.alembic_diff_count, result.alembic_missing])
    tmp_path.replace(stats_path)

MAX_EXPORT_ATTEMPTS = 3

def run_single_export(
    output_root: Path,
    installation_date: datetime.date,
    install_via_alembic: bool,
    update_before_migration: bool,
) -> ExportResult:
    result: subprocess.CompletedProcess | None = None
    for attempt in range(1, MAX_EXPORT_ATTEMPTS + 1):
        output_dir = get_output_dir(output_root, installation_date, install_via_alembic, update_before_migration)
        log_path = output_dir / "export_log.txt"

        cmd = [
            str(Path(sys.executable).with_name("alembic-test")), "export", "single",
            "--installation-date", installation_date.isoformat(),
            "--install-via-alembic" if install_via_alembic else "--no-alembic",
            "--update-before-migration" if update_before_migration else "--no-update",
        ]
        click.secho(f"Running {shlex.join(cmd)} (attempt {attempt}/{MAX_EXPORT_ATTEMPTS}, log: {log_path})...", fg="green")

        shell_command = f"set -o pipefail; {shlex.join(cmd)} 2>&1 | tee {shlex.quote(str(log_path))}"
        result = subprocess.run(["bash", "-c", shell_command])

        if result.returncode == 0:
            info_path = output_dir / "export_info.json"
            info = json.loads(info_path.read_text()) if info_path.exists() else {}
            return ExportResult(
                exit_code=0,
                alembic_diff_count=info.get("alembic_diff_count", 0),
                alembic_missing=info.get("stamp_applied", False),
            )

        click.secho(f"Attempt {attempt}/{MAX_EXPORT_ATTEMPTS} for {output_dir.name} failed.", fg="red")
        failure_dir = output_root / f"{output_dir.name}-failure-{attempt}"
        if failure_dir.exists():
            shutil.rmtree(failure_dir)
        output_dir.rename(failure_dir)

    if result is None:
        raise RuntimeError("No export attempt was executed.")
    return ExportResult(exit_code=result.returncode)

@click.command("matrix")
@click.option("--one", is_flag=True, default=False, help="Stop after producing a single result.")
def matrix_export(one: bool) -> None:
    output_root = Path.cwd() / "exports"
    output_root.mkdir(parents=True, exist_ok=True)
    stats_path = output_root / "export_stats.csv"
    results = load_matrix_results(stats_path)

    for installation_date in month_range(datetime.date(2025, 8, 1), datetime.date(2026, 6, 1)):
        for install_via_alembic in (True, False):
            for update_before_migration in (True, False):
                key = get_output_dir(output_root, installation_date, install_via_alembic, update_before_migration).name
                existing = results.get(key)
                if existing is not None and existing.succeeded:
                    click.secho(f"Skipping {key}, already succeeded.", fg="yellow")
                    continue

                click.secho(f"Running {key}...", fg="green")

                results[key] = run_single_export(output_root, installation_date, install_via_alembic, update_before_migration)
                write_matrix_results(stats_path, results)

                if one:
                    return
