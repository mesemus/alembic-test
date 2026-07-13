import csv
import json
from dataclasses import dataclass
from pathlib import Path
import shlex
import subprocess
import sys
from time import sleep

import click
from src.alembic_test.db_signature import create_db_signature
from src.alembic_test.shared import (
    check_for_outstanding_alembic_migrations,
    dump_alembic_version_table,
    dump_database,
    import_database,
    parse_alembic_diff_count,
    print_step,
    recreate_docker_compose,
    run_pre_migration_script,
    run_upgrade_heads_in_t14,
)

@click.command("single")
@click.argument("export-dir", required=True, type=click.Path(exists=True, file_okay=False, path_type=Path))
def single_import(export_dir: Path) -> None:
    click.secho(f"Importing from {export_dir}")

    print_step("1-2. Remove any running containers (tt or t14) and run the compose in t14")
    recreate_docker_compose("14")
    sleep(15)

    print_step(f"3. Import the database from {export_dir} using psql")
    import_database(export_dir)

    print_step("4. Run the pre-migration script")
    run_pre_migration_script()

    print_step("5. Run the migrations")
    run_upgrade_heads_in_t14()
    #
    # needs indices etc. so commented out for now
    # run_data_migration_script()

    print_step("6. Dump the Alembic version table after upgrade")
    dump_alembic_version_table(
        export_dir / "alembic_v14_after_update.txt",
        user="t14",
        password="t14",
        database="t14",
    )

    print_step("7. Check alembic consistency between sources and database")
    check_for_outstanding_alembic_migrations(export_dir / "alembic_import_diff.txt")

    print_step("8. Dump the database structure signature")
    db_signature = create_db_signature(host="localhost", port=5432, user="t14", password="t14", database="t14")
    (export_dir / "db_structure_v14.json").write_text(json.dumps(db_signature, indent=2, sort_keys=True))

    print_step(f"9. Dump the database to {export_dir / 'dump_v14.sql'}")
    dump_database(export_dir / "dump_v14.sql", user="t14", password="t14", database="t14")


@dataclass
class ImportResult:
    exit_code: int
    alembic_diff_count: int = 0

    @property
    def succeeded(self) -> bool:
        return self.exit_code == 0


def load_import_matrix_results(stats_path: Path) -> dict[str, ImportResult]:
    results: dict[str, ImportResult] = {}
    if not stats_path.exists():
        return results
    with stats_path.open("r", newline="") as stats_file:
        for row in csv.DictReader(stats_file):
            results[row["export_dir"]] = ImportResult(
                exit_code=int(row["exit_code"]),
                alembic_diff_count=int(row.get("alembic diff") or 0),
            )
    return results

def write_import_matrix_results(stats_path: Path, results: dict[str, ImportResult]) -> None:
    tmp_path = stats_path.with_suffix(".csv.tmp")
    with tmp_path.open("w", newline="") as stats_file:
        writer = csv.writer(stats_file)
        writer.writerow(["export_dir", "exit_code", "alembic diff"])
        for export_dir, result in sorted(results.items()):
            writer.writerow([export_dir, result.exit_code, result.alembic_diff_count])
    tmp_path.replace(stats_path)


def required_import_artifacts_present(export_dir: Path) -> bool:
    return all(
        (export_dir / path).exists()
        for path in (
            "alembic_import_diff.txt",
            "alembic_v14_after_update.txt",
            "db_structure_v14.json",
            "dump_v14.sql",
        )
    )


def read_import_result(export_dir: Path, exit_code: int) -> ImportResult:
    diff_path = export_dir / "alembic_import_diff.txt"
    alembic_diff_count = 0
    if diff_path.exists():
        alembic_diff_count = parse_alembic_diff_count(diff_path.read_text())
    return ImportResult(exit_code=exit_code, alembic_diff_count=alembic_diff_count)

@click.command("matrix")
@click.option("--one", is_flag=True, default=False, help="Stop after producing a single result.")
def matrix_import(one: bool) -> None:
    exports_root = Path.cwd() / "exports"
    stats_path = exports_root / "import_stats.csv"
    results = load_import_matrix_results(stats_path)

    export_dirs = sorted(
        p for p in exports_root.iterdir()
        if p.is_dir() and p.name.startswith("invenio") and "-failure-" not in p.name
    )

    for export_dir in export_dirs:
        key = export_dir.name
        existing = results.get(key)
        if existing is not None and existing.succeeded and required_import_artifacts_present(export_dir):
            click.secho(f"Skipping {key}, already succeeded.", fg="yellow")
            continue

        log_path = export_dir / "import_log.txt"

        cmd = [str(Path(sys.executable).with_name("alembic-test")), "import", "single", str(export_dir)]
        click.secho(f"Running {shlex.join(cmd)} (log: {log_path})...", fg="green")

        shell_command = f"set -o pipefail; {shlex.join(cmd)} 2>&1 | tee {shlex.quote(str(log_path))}"
        result = subprocess.run(["bash", "-c", shell_command])

        results[key] = read_import_result(export_dir, result.returncode)
        write_import_matrix_results(stats_path, results)

        if one:
            return
