from collections import namedtuple
import csv
import datetime
import json
import os
from pathlib import Path
import shlex
import subprocess
from time import sleep
import urllib.request

import click
from packaging.utils import canonicalize_name
from packaging.version import InvalidVersion, Version
import tomlkit
from tqdm import tqdm

repository_dir = Path.cwd() / "tt"
pipfile_path = repository_dir / "Pipfile"
pipfile_backup_path = repository_dir / "Pipfile.backup"
pipfile_lock_path = repository_dir / "Pipfile.lock"
pypi_cache_file = Path.cwd() / "pypi_cache.json"


@click.group()
def cli() -> None:
    pass

def get_output_dir(
    output_root: Path, installation_date: datetime.date, install_via_alembic: bool, update_before_migration: bool
) -> Path:
    output_dir = output_root / (
        f"invenio-{installation_date}-{'alembic' if install_via_alembic else 'no-alembic'}"
        f"-{'upgraded' if update_before_migration else 'not-upgraded'}"
    )
    output_dir.mkdir(parents=True, exist_ok=True)
    return output_dir

@cli.command("single")
@click.option("--installation-date", "installation_date_str")
@click.option("--install-via-alembic/--no-alembic")
@click.option("--update-before-migration/--no-update")
def single(installation_date_str: str | None, install_via_alembic: bool, update_before_migration: bool) -> None:
    if installation_date_str is None:
        installation_date_str = datetime.date.today().isoformat()
    installation_date = datetime.date.fromisoformat(installation_date_str)
    output_dir = get_output_dir(Path.cwd() / "output", installation_date, install_via_alembic, update_before_migration)
    output_file_name = output_dir / "dump.sql"
    initial_dependencies_path = output_dir / "initial_dependencies.csv"
    dependencies_before_date_path = output_dir / "dependencies_before_date.csv"


    click.secho(f"""
This command expects that a repository called "tt" is generated in the current directory.
To generate it, run:
    invenio-cli init -c v13.0

It will then:
    1. If there is a Pipfile.backup, restore it to Pipfile
    2. Remove the lock file and virtualenv and lock again
    3. List the installed packages
    4. On PyPI, find out which versions were available before
       the installation date
    5. Add these versions to the Pipfile and lock again
    6. Run invenio-cli install
    7. Drop and re-create docker compose
    8. Run invenio db init
    9a. If install-via-alembic, run alembic upgrade heads
    9b.     otherwise invenio db create
    10. If update-before-migration, restore the backup of the pipfile,
        remove & relock & reinstall the pipfile environment, run invenio-cli install
        and run alembic upgrade heads
    11. Dump the database via pgdump to {output_file_name}
""")

    restore_backup()

    if initial_dependencies_path.exists():
        click.secho("Restoring initial dependencies...", fg="green")
        dependencies = list(
            Dependency(name=row["name"], version=row["version"])
            for row in csv.DictReader(initial_dependencies_path.open())
        )
    else:
        relock_pipfile_and_install()
        dependencies = load_dependencies()
        save_dependencies_csv(dependencies, output_dir / "initial_dependencies.csv")

    if dependencies_before_date_path.exists():
        click.secho("Restoring dependencies before date...", fg="green")
        dependencies_before_date = list(
            Dependency(name=row["name"], version=row["version"])
            for row in csv.DictReader(dependencies_before_date_path.open())
        )
    else:
        dependencies_before_date = get_versions_before_date(dependencies, installation_date)
        save_dependencies_csv(dependencies_before_date, dependencies_before_date_path)

    apply_versions_before_date(dependencies_before_date)
    run_invenio_cli_install()
    recreate_docker_compose()
    sleep(15)
    init_database(install_via_alembic)
    if update_before_migration:
        run_update_before_migration()
    dump_database(output_file_name)


def restore_backup() -> None:
    if pipfile_backup_path.exists():
        click.secho("Restoring backup Pipfile...", fg="green")
        pipfile_backup_path.rename(pipfile_path)
    else:
        click.secho("No backup Pipfile found, skipping restore.", fg="yellow")
    # copy back to the backup location
    click.secho("Saving backup Pipfile...", fg="green")
    pipfile_path.copy(pipfile_backup_path)

def venv_free_env() -> dict[str, str]:
    venv_dir = os.environ.get("VIRTUAL_ENV")
    env = {
        key: value
        for key, value in os.environ.items()
        if key not in ("VIRTUAL_ENV", "PIPENV_ACTIVE", "PYTHONHOME")
    }
    if venv_dir:
        venv_bin = str(Path(venv_dir) / "bin")
        env["PATH"] = os.pathsep.join(
            part for part in env.get("PATH", "").split(os.pathsep) if part != venv_bin
        )
    return env

def run_outside_venv(*args, **kwargs):
    kwargs.setdefault("cwd", repository_dir)
    kwargs.setdefault("env", venv_free_env())
    return subprocess.run(*args, **kwargs)

def remove_pipfile_lock() -> None:
    if pipfile_lock_path.exists():
        click.secho("Removing existing Pipfile.lock...", fg="green")
        pipfile_lock_path.unlink()

def remove_pipfile_venv() -> None:
    result = subprocess.run(
        ["pipenv", "--rm"],
        cwd=repository_dir,
        env=venv_free_env(),
        capture_output=True,
        text=True,
    )
    if result.returncode == 0:
        click.secho("Removed existing virtualenv.", fg="green")
    else:
        click.secho("No existing virtualenv found.", fg="yellow")

def relock_pipfile_and_install() -> None:
    click.secho("Relocking Pipfile...", fg="green")
    remove_pipfile_lock()
    remove_pipfile_venv()
    run_outside_venv(["pipenv", "lock"], check=True)
    run_outside_venv(["pipenv", "sync"], check=True)

Dependency = namedtuple("Dependency", ["name", "version"])

def load_dependencies() -> list[Dependency]:
    click.secho("Loading dependencies from Pipfile.lock...", fg="green")
    lock_data = json.loads(pipfile_lock_path.read_text())

    dependencies = []
    for section in ("default", "develop"):
        for name, info in lock_data.get(section, {}).items():
            version = info.get("version")
            if version is None:
                continue
            dependencies.append(Dependency(name, version.removeprefix("==")))

    return dependencies

def save_dependencies_csv(dependencies: list[Dependency], path: Path) -> None:
    with path.open("w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["name", "version"])
        writer.writerows(sorted(dependencies))

def load_pypi_cache() -> dict:
    if pypi_cache_file.exists():
        return json.loads(pypi_cache_file.read_text())
    return {}

def save_pypi_cache(cache: dict) -> None:
    tmp_path = pypi_cache_file.with_name(pypi_cache_file.name + ".tmp")
    tmp_path.write_text(json.dumps(cache))
    tmp_path.replace(pypi_cache_file)

def fetch_pypi_releases(package_name: str) -> list[dict]:
    url = f"https://pypi.org/pypi/{package_name}/json"
    with urllib.request.urlopen(url) as response:
        data = json.load(response)

    releases = []
    for version, files in data["releases"].items():
        upload_times = [
            datetime.datetime.fromisoformat(f["upload_time_iso_8601"])
            for f in files
            if "upload_time_iso_8601" in f
        ]
        if not upload_times:
            continue
        releases.append({"version": version, "date": min(upload_times).date().isoformat()})
    return releases

def pick_release_before_date(releases: list[dict], date: datetime.date, current_version: str) -> str | None:
    try:
        current = Version(current_version)
    except InvalidVersion:
        current = None

    best_version = None
    best_parsed = None
    for release in releases:
        release_date = datetime.date.fromisoformat(release["date"])
        if release_date >= date:
            continue

        try:
            parsed_version = Version(release["version"])
        except InvalidVersion:
            continue
        if parsed_version.is_prerelease:
            continue
        if current is not None and parsed_version > current:
            continue

        if best_parsed is None or parsed_version > best_parsed:
            best_parsed = parsed_version
            best_version = release["version"]
    return best_version

def get_version_before_date(
    package_name: str, date: datetime.date, current_version: str, cache: dict | None = None, verbose: bool = True
) -> str:
    owns_cache = cache is None
    if owns_cache:
        cache = load_pypi_cache()

    if verbose:
        click.secho(f"Getting version of {package_name} before {date}...", fg="green")

    releases = cache.get(package_name)
    if releases is None:
        releases = fetch_pypi_releases(package_name)
        cache[package_name] = releases
        save_pypi_cache(cache)

    best_version = pick_release_before_date(releases, date, current_version)

    if verbose:
        if best_version is None:
            click.secho(f"No version of {package_name} found before {date}", fg="red")
        else:
            click.secho(f"  {package_name}=={best_version}", fg="cyan")
    return best_version or current_version

def get_versions_before_date(dependencies: list[Dependency], date: datetime.date) -> list[Dependency]:
    cache = load_pypi_cache()
    progress = tqdm(dependencies)
    resolved = []
    for dependency in progress:
        progress.set_description(f"{dependency.name:<30}")
        resolved.append(
            Dependency(dependency.name, get_version_before_date(dependency.name, date, dependency.version, cache=cache, verbose=False))
        )
    return resolved

def write_versions_to_pipfile(dependencies: list[Dependency]) -> None:
    click.secho("Writing resolved versions to Pipfile...", fg="green")
    remaining = {canonicalize_name(dependency.name): dependency for dependency in dependencies}

    doc = tomlkit.parse(pipfile_path.read_text())
    for section_name in ("packages", "dev-packages"):
        section = doc.get(section_name)
        if section is None:
            continue
        for name in list(section.keys()):
            dependency = remaining.pop(canonicalize_name(name), None)
            if dependency is None:
                continue
            value = section[name]
            if isinstance(value, str):
                section[name] = f"<={dependency.version}"
            elif "path" in value or "editable" in value:
                continue
            else:
                value["version"] = f"<={dependency.version}"

    if remaining:
        packages_section = doc.get("packages")
        if packages_section is None:
            packages_section = tomlkit.table()
            doc["packages"] = packages_section
        for dependency in sorted(remaining.values()):
            packages_section[dependency.name] = f"<={dependency.version}"

    pipfile_path.write_text(tomlkit.dumps(doc))

def apply_versions_before_date(dependencies: list[Dependency]) -> None:
    write_versions_to_pipfile(dependencies)
    relock_pipfile_and_install()

def run_invenio_cli_install() -> None:
    click.secho("Running invenio-cli install python...", fg="green")
    run_outside_venv(["invenio-cli", "install", "python"], check=True)
    click.secho("Running invenio-cli install symlink...", fg="green")
    run_outside_venv(["invenio-cli", "install", "symlink"], check=True)

def recreate_docker_compose() -> None:
    click.secho("Dropping and re-creating docker compose services...", fg="green")
    subprocess.run(["docker", "compose", "down", "--volumes"], cwd=repository_dir, check=True)
    subprocess.run(["docker", "compose", "up", "-d"], cwd=repository_dir, check=True)

def alembic_version_table_exists() -> bool:
    env = dict(os.environ)
    env["PGPASSWORD"] = "tt"
    result = subprocess.run(
        ["psql", "-h", "localhost", "-p", "5432", "-U", "tt", "-d", "tt", "-tAc",
         "SELECT 1 FROM information_schema.tables WHERE table_name = 'alembic_version'"],
        env=env,
        capture_output=True,
        text=True,
        check=True,
    )
    return result.stdout.strip() == "1"

def init_database(install_via_alembic: bool) -> None:
    click.secho("Running invenio db init...", fg="green")
    run_outside_venv(["pipenv", "run", "invenio", "db", "init"], check=True)

    if install_via_alembic:
        click.secho("Running alembic upgrade heads...", fg="green")
        run_outside_venv(["pipenv", "run", "invenio", "alembic", "upgrade", "heads"], check=True)
    else:
        click.secho("Running invenio db create...", fg="green")
        run_outside_venv(["pipenv", "run", "invenio", "db", "create"], check=True)

        if not alembic_version_table_exists():
            click.secho("No alembic_version table found, running invenio alembic stamp...", fg="green")
            run_outside_venv(["pipenv", "run", "invenio", "alembic", "stamp"], check=True)

def run_update_before_migration() -> None:
    click.secho("Restoring backup Pipfile before migration...", fg="green")
    restore_backup()
    relock_pipfile_and_install()
    run_invenio_cli_install()
    click.secho("Running alembic upgrade heads...", fg="green")
    run_outside_venv(["pipenv", "run", "invenio", "alembic", "upgrade", "heads"], check=True)

def dump_database(output_file_name: Path) -> None:
    click.secho(f"Dumping database to {output_file_name}...", fg="green")
    env = dict(os.environ)
    env["PGPASSWORD"] = "tt"
    with output_file_name.open("w") as f:
        subprocess.run(
            ["pg_dump", "-h", "localhost", "-p", "5432", "-U", "tt", "-d", "tt"],
            env=env,
            stdout=f,
            check=True,
        )

def month_range(start: datetime.date, end: datetime.date):
    current = start
    while current <= end:
        yield current
        next_month = current.month % 12 + 1
        next_year = current.year + (current.month // 12)
        current = datetime.date(next_year, next_month, 1)

def load_matrix_results(stats_path: Path) -> dict[tuple[str, bool, bool], int]:
    results: dict[tuple[str, bool, bool], int] = {}
    if not stats_path.exists():
        return results
    with stats_path.open("r", newline="") as stats_file:
        for row in csv.DictReader(stats_file):
            key = (row["installation_date"], row["install_via_alembic"] == "True", row["update_before_migration"] == "True")
            results[key] = int(row["exit_code"])
    return results

def write_matrix_results(stats_path: Path, results: dict[tuple[str, bool, bool], int]) -> None:
    tmp_path = stats_path.with_suffix(".csv.tmp")
    with tmp_path.open("w", newline="") as stats_file:
        writer = csv.writer(stats_file)
        writer.writerow(["installation_date", "install_via_alembic", "update_before_migration", "exit_code"])
        for (installation_date, install_via_alembic, update_before_migration), exit_code in sorted(results.items()):
            writer.writerow([installation_date, install_via_alembic, update_before_migration, exit_code])
    tmp_path.replace(stats_path)

@cli.command("matrix")
@click.option("--one", is_flag=True, default=False, help="Stop after producing a single result.")
def matrix(one: bool) -> None:
    output_root = Path.cwd() / "output"
    output_root.mkdir(parents=True, exist_ok=True)
    stats_path = output_root / "stats.csv"
    results = load_matrix_results(stats_path)

    for installation_date in month_range(datetime.date(2025, 8, 1), datetime.date(2026, 6, 1)):
        for install_via_alembic in (True, False):
            for update_before_migration in (True, False):
                key = (installation_date.isoformat(), install_via_alembic, update_before_migration)
                if results.get(key) == 0:
                    click.secho(f"Skipping {key}, already succeeded.", fg="yellow")
                    continue

                click.secho(f"Running {key}...", fg="green")

                output_dir = get_output_dir(output_root, installation_date, install_via_alembic, update_before_migration)
                log_path = output_dir / "log.txt"

                cmd = [
                    "alembic-test", "single",
                    "--installation-date", installation_date.isoformat(),
                    "--install-via-alembic" if install_via_alembic else "--no-alembic",
                    "--update-before-migration" if update_before_migration else "--no-update",
                ]
                click.secho(f"Running {shlex.join(cmd)} (log: {log_path})...", fg="green")

                shell_command = f"set -o pipefail; {shlex.join(cmd)} 2>&1 | tee {shlex.quote(str(log_path))}"
                result = subprocess.run(["bash", "-c", shell_command])

                results[key] = result.returncode
                write_matrix_results(stats_path, results)

                if one:
                    return
