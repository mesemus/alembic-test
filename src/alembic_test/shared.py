from collections import namedtuple
import csv
import datetime
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
from typing import Literal
import urllib.request

import click
from packaging.utils import canonicalize_name
from packaging.version import InvalidVersion, Version
import tomlkit
from tqdm import tqdm

repository_dir = Path.cwd() / "tt"
t14_repository_dir = Path.cwd() / "t14"
pipfile_path = repository_dir / "Pipfile"
pipfile_backup_path = repository_dir / "Pipfile.backup"
pipfile_lock_path = repository_dir / "Pipfile.lock"
pypi_cache_file = Path.cwd() / "pypi_cache.json"

Dependency = namedtuple("Dependency", ["name", "version"])

def print_step(title: str) -> None:
    banner = "=" * max(len(title) + 4, 60)
    click.secho(f"\n{banner}\n  {title}\n{banner}\n", fg="cyan", bold=True)

def get_output_dir(
    output_root: Path, installation_date: datetime.date, install_via_alembic: bool, update_before_migration: bool
) -> Path:
    output_dir = output_root / (
        f"invenio-{installation_date}-{'upgraded' if update_before_migration else 'original'}"
        f"-{'alembic' if install_via_alembic else 'create'}"
    )
    output_dir.mkdir(parents=True, exist_ok=True)
    return output_dir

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

def recreate_docker_compose(version: Literal["13", "14"] = "13") -> None:
    click.secho("Dropping and re-creating docker compose services...", fg="green")
    subprocess.run(["docker", "compose", "down", "--volumes"], cwd=repository_dir, check=True)
    click.secho("Tearing down conflicting docker compose services in t14...", fg="green")
    subprocess.run(["docker", "compose", "down", "--volumes"], cwd=t14_repository_dir, check=True)

    if version == "14":
        subprocess.run(["docker", "compose", "up", "-d"], cwd=t14_repository_dir, check=True)
    else:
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

# invenio_communities' fbe746957cfc ("Create member tables") creates
# communities_members.group_id as an Integer FK to accounts_role.id. It lives on a branch
# independent from f9843093f686 ("Change FK AccountsRole to string (upgrade recipe)"),
# which walks existing FK columns referencing accounts_role and converts them to string.
# For some dependency-version combinations alembic's default branch interleaving runs the
# recipe first, so the new column doesn't exist yet and never gets converted, causing a
# DatatypeMismatch when the FK is created. Staging fbe746957cfc *before* anything else runs
# guarantees the column is created while accounts_role.id is still an Integer, so the
# recipe picks it up correctly later. This has to happen before the first upgrade attempt:
# once the recipe has already committed (as happens when a plain "upgrade heads" fails
# partway through), the mismatch has already happened and retrying can't undo it.
ALEMBIC_ORDERING_FIX_REVISIONS = ["fbe746957cfc"]

def run_alembic_upgrade_heads() -> None:
    for revision in ALEMBIC_ORDERING_FIX_REVISIONS:
        # A no-op if this revision is already applied, and fails harmlessly (revision not
        # found) if it isn't part of the currently pinned dependency versions at all - in
        # both cases we just fall through to the regular upgrade below.
        result = run_outside_venv(["pipenv", "run", "invenio", "alembic", "upgrade", revision])
        if result.returncode != 0:
            click.secho(
                f"Could not stage {revision} ahead of time (likely not applicable to "
                "this dependency version); continuing with the regular upgrade.",
                fg="yellow",
            )

    click.secho("Running alembic upgrade heads...", fg="green")
    run_outside_venv(["pipenv", "run", "invenio", "alembic", "upgrade", "heads"], check=True)

def init_database(install_via_alembic: bool) -> bool:
    """Initializes the database. Returns whether alembic_version was missing and had to be stamped."""
    click.secho("Running invenio db init...", fg="green")
    run_outside_venv(["pipenv", "run", "invenio", "db", "init"], check=True)

    if install_via_alembic:
        run_alembic_upgrade_heads()
        return False

    click.secho("Running invenio db create...", fg="green")
    run_outside_venv(["pipenv", "run", "invenio", "db", "create"], check=True)

    stamp_applied = not alembic_version_table_exists()
    if stamp_applied:
        click.secho("No alembic_version table found, running invenio alembic stamp...", fg="green")
        run_outside_venv(["pipenv", "run", "invenio", "alembic", "stamp"], check=True)
    return stamp_applied

def run_update_before_migration() -> None:
    click.secho("Restoring backup Pipfile before migration...", fg="green")
    restore_backup()
    relock_pipfile_and_install()
    run_invenio_cli_install()
    run_alembic_upgrade_heads()

def dump_database(
    output_file_name: Path, *, user: str = "tt", password: str = "tt", database: str = "tt"
) -> None:
    click.secho(f"Dumping database to {output_file_name}...", fg="green")
    env = dict(os.environ)
    env["PGPASSWORD"] = password
    with output_file_name.open("w") as f:
        subprocess.run(
            ["pg_dump", "-h", "localhost", "-p", "5432", "-U", user, "-d", database],
            env=env,
            stdout=f,
            check=True,
        )

def dump_alembic_version_table(
    output_file_name: Path, *, user: str = "tt", password: str = "tt", database: str = "tt"
) -> None:
    click.secho(f"Dumping alembic_version table to {output_file_name}...", fg="green")
    env = dict(os.environ)
    env["PGPASSWORD"] = password
    with output_file_name.open("w") as f:
        subprocess.run(
            ["psql", "-h", "localhost", "-p", "5432", "-U", user, "-d", database, "-t",
             "-c", "SELECT version_num FROM alembic_version ORDER BY version_num"],
            env=env,
            stdout=f,
            check=True,
        )

def import_database(export_dir: Path) -> None:
    dump_path = export_dir / "dump_v13.sql"
    click.secho(f"Importing database from {dump_path}...", fg="green")
    env = dict(os.environ)
    env["PGPASSWORD"] = "t14"
    result = subprocess.run(
        ["psql", "-h", "localhost", "-p", "5432", "-U", "t14", "-d", "t14", "-f", str(dump_path)],
        env=env,
    )
    if result.returncode != 0:
        click.secho(
            "psql reported errors during import. This is expected, since the export "
            "and this database have different owners.",
            fg="yellow",
        )

def run_script_in_t14_shell(script_path: Path) -> None:
    subprocess.run(
        [str(t14_repository_dir / ".venv" / "bin" / "invenio"), "shell", str(script_path)],
        cwd=t14_repository_dir,
        env=venv_free_env(),
        check=True,
    )

def run_pre_migration_script() -> None:
    click.secho("Running pre-migration script...", fg="green")
    script_path = Path.cwd() / "v14-patches/invenio-app-rdm/invenio_app_rdm" / "upgrade_scripts" / "prepare_migration_13_0_to_14_0.py"
    run_script_in_t14_shell(script_path)

def run_data_migration_script() -> None:
    click.secho("Running data migration script...", fg="green")
    script_path = Path.cwd() / "v14-patches/invenio-app-rdm/invenio_app_rdm" / "upgrade_scripts" / "migrate_13_0_to_14_0.py"
    run_script_in_t14_shell(script_path)

def run_upgrade_heads_in_t14() -> None:
    click.secho("Running alembic upgrade heads in t14...", fg="green")
    subprocess.run(
        [str(t14_repository_dir / ".venv" / "bin" / "invenio"), "alembic", "upgrade", "heads"],
        cwd=t14_repository_dir,
        env=venv_free_env(),
        check=True,
    )

ALEMBIC_DIFF_SCRIPT = (
    "from pprint import pformat\n"
    "from flask import current_app\n"
    "diff = current_app.extensions['alembic'].compare_metadata()\n"
    "print(f'ALEMBIC_DIFF_COUNT:{len(diff)}')\n"
    "for entry in diff:\n"
    "    print('-', pformat(entry, width=100).replace(chr(10), chr(10) + '  '))\n"
)

def parse_alembic_diff_count(stdout: str) -> int:
    match = re.search(r"^ALEMBIC_DIFF_COUNT:(\d+)$", stdout, re.MULTILINE)
    if not match:
        raise click.ClickException(f"Could not determine alembic diff count from output:\n{stdout}")
    return int(match.group(1))

def check_for_outstanding_alembic_migrations(output_path: Path | None = None) -> int:
    click.secho("Checking for outstanding alembic migrations...", fg="green")

    with tempfile.NamedTemporaryFile("w", suffix=".py", delete=True) as f:
        f.write(ALEMBIC_DIFF_SCRIPT)
        f.flush()
        script_path = Path(f.name)

        result = subprocess.run(
            [str(t14_repository_dir / ".venv" / "bin" / "invenio"), "shell", str(script_path)],
            cwd=t14_repository_dir,
            env=venv_free_env(),
            capture_output=True,
            text=True,
            check=True,
        )

    if output_path is not None:
        output_path.write_text(result.stdout)

    diff_count = parse_alembic_diff_count(result.stdout)
    if diff_count > 0:
        click.secho(
            f"{diff_count} outstanding alembic migration(s) found after import (not failing the import):",
            fg="yellow",
        )
        click.secho(result.stdout, fg="yellow")
    return diff_count

def check_alembic_consistency(output_dir: Path) -> int:
    """Checks alembic metadata consistency. Returns the number of differences found."""
    click.secho("Checking alembic consistency between sources and database...", fg="green")

    with tempfile.NamedTemporaryFile("w", suffix=".py", delete=True) as f:
        f.write(ALEMBIC_DIFF_SCRIPT)
        f.flush()
        script_path = Path(f.name)

        result = run_outside_venv(
            ["pipenv", "run", "invenio", "shell", str(script_path)],
            capture_output=True,
            text=True,
            check=True,
        )

    diff_count = parse_alembic_diff_count(result.stdout)
    if diff_count > 0:
        click.secho(
            f"{diff_count} outstanding alembic migration(s) found (not failing the export):", fg="yellow"
        )
        click.secho(result.stdout, fg="yellow")
        (output_dir / "alembic_diff.txt").write_text(result.stdout)
    return diff_count

def month_range(start: datetime.date, end: datetime.date):
    current = start
    while current <= end:
        yield current
        next_month = current.month % 12 + 1
        next_year = current.year + (current.month // 12)
        current = datetime.date(next_year, next_month, 1)
