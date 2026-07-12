import click

from .export_db import matrix_export, single_export
from .import_db import matrix_import, single_import

@click.group()
def cli() -> None:
    pass

@cli.group("export")
def export_group() -> None:
    pass

@cli.group("import")
def import_group() -> None:
    pass

export_group.add_command(single_export)
export_group.add_command(matrix_export)

import_group.add_command(single_import)
import_group.add_command(matrix_import)
