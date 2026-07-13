# Migration v13 -> v14 tests

## Setup

A v13 repository exists in `tt`, and a v14 repository exists in `t14`. The v13 repository has been generated but not installed, t14 repository has been compiled (invenio-cli install).

## Test approach

The tests are split into an export-from-v13 phase and an import-into-v14 phase.

### Export from v13

The goal is to simulate a real-world v13 repository that was installed at some point between August 2025 and June 2026. To do so, the actual dependencies are frozen to get a list of packages, and then PyPI is used to determine which version of each package was available at the time. The Pipfile is then modified to include those package versions. The `==` operator is not used to pin packages to a specific version; instead, the `<=` operator is used to allow for slight version incompatibilities.

Different scenarios are then simulated to reflect how the v13 repository might have been installed and used over time.

At the end of each scenario, a check is performed to confirm that the source models are consistent with the Alembic state.

Results are persisted into the exports/invenio-<installation-date>-<scenario> folder.

#### Scenario 1: Regular installation

This scenario simulates a regular installation of the v13 repository, that is, `invenio db init create` as if it were called from `invenio-cli`. The repository is kept as-is, without any modifications — that is, the user has not upgraded the repository to a newer set of v13 libraries.

#### Scenario 2: Regular installation + subsequent upgrade

Installation is performed as in Scenario 1, but the repository is then upgraded to a newer set of v13 libraries. To do so, after the initial installation, the Pipfile is replaced with the original Pipfile from the actual v13 repository, and the dependencies are then locked and synced. After that, `invenio alembic upgrade heads` is run to upgrade the database schema to the latest version.

#### Scenario 3: Alembic installation

This scenario starts from an empty database (`invenio db init`) and then runs `invenio alembic upgrade heads` to upgrade the database schema to the latest version. This might somewhat simulate a case where the user upgraded from RDM 12 to v13 and then did not upgrade to the latest v13 releases.

#### Scenario 4: Alembic installation + subsequent upgrade

This scenario is the same as Scenario 3, but the repository is then upgraded in the same way as in Scenario 2.

### Import into v14

To import data to v14, an installed rc2 of RDM14 is used. The database is then emptied, `psql` is used to import the exported data, the pre-migration script is run, and `invenio alembic upgrade heads` is subsequently run to upgrade the database schema to the latest version. No data migrations are run because the database is empty. A final check then compares the Alembic state in the database with the codebase. If there are outstanding migrations, they are reported as warnings and written to `alembic_import_diff.txt` rather than causing the import to fail.

## Problems & Solutions - Exports

### `alembic_version` not generated after v13 install

Randomly, alembic_version table is not generated after v13 install. This
will be a problem with real repositories as without this table they cannot
upgrade to v14.

We need to document this issue and provide a workaround. A possible solution
is to instruct users to run a stamp. An extra care should be taken then - 
users should check that the database and models are consistent. 

**Priority A:** It is already fixed in v13 (Werner's fix was released in invenio-db 2.5.0), so newly installed v13 repositories should not have this issue. We need to document it for already generated v13 repositories.

### Invalid alembic order on v13 install & upgrade

During the export phase, there is a problem with Alembic being applied in an incorrect order: foreign keys point to a column whose type is being changed, which causes the constraint to be violated and the migration to fail.

This is handled by forcing Alembic to run in a specific order so that it first drops the foreign key, then changes the column type, and finally re-creates the foreign key:

```bash
pipenv run invenio alembic upgrade fbe746957cfc
pipenv run invenio alembic upgrade heads
```

This ensures that Invenio can be installed via Alembic and upgraded to the latest v13 release.

### Inconsistent state between database, alembic files and python model

The following table shows the number of Alembic diffs between the database and the Python model for different installation scenarios. A star means that a stamp had to be applied because no `alembic_version` was generated during initialization.

| Date | Original/Create | Original/Alembic | Upgraded/Create | Upgraded/Alembic |
|------|------------------|-------------------|------------------|-------------------|
| 2025-08-01 | 1* | 40 | 0* | 39 |
| 2025-09-01 | 1* | 40 | 0* | 39 |
| 2025-10-01 | 1* | 40 | 0* | 39 |
| 2025-11-01 | 1* | 39 | 1* | 39 |
| 2025-12-01 | 1* | 39 | 1* | 39 |
| 2026-01-01 | 1* | 39 | 1* | 39 |
| 2026-02-01 | 1* | 39 | 1* | 39 |
| 2026-03-01 | 1* | 39 | 1* | 39 |
| 2026-04-01 | 1 | 39 | 1 | 39 |
| 2026-05-01 | 1 | 39 | 1 | 39 |
| 2026-06-01 | 1 | 39 | 1 | 39 |

#### Alembic-initiated instance differences

|  Affected tables | Type of difference |
|---|---|
| `checks_config`, `checks_run` | Column type changed (plain string → choice/enum type) — 2 |
| `collections_collection`, `collections_collection_tree` | Column nullability changed (2); foreign key redefined with different delete behavior (1 remove + 1 add) |
| `communities_files` | Unique index restructured — old id+key index dropped, replaced by a separate record_id index and a new record_id+key unique index (3) |
| `rdm_drafts_files`, `rdm_drafts_media_files`, `rdm_records_files`, `rdm_records_media_files` + their `*_version` tables | Same index restructuring as `communities_files`, repeated per table (15); several version-table columns changed nullability (10) |
| `oaiserver_set` | Column default value changed — 1 |
| `rdm_records_secret_links` | Column default value changed — 2 |
| `transaction` | Column removed (`user_id`), along with its foreign key and index — 3 |

Note: for `transaction`, there are more details below.

#### db create-initiated instance differences

| Affected tables | Type of difference |
|---|---|
| `files_object` | Partial unique index `ix_uq_partial_files_object_is_head` on `bucket_id+key` is missing |

## Problems & Solutions - Imports

### Server default in invenio-jobs

There is a pending https://github.com/inveniosoftware/invenio-jobs/pull/140/changes that needs to be applied; otherwise, v14 has sources that are inconsistent with the Alembic migrations. There is also https://github.com/inveniosoftware/invenio-db/pull/216, which enables server-side default validation in all tests that use `test_alembic_context`.

**Priority A:** needs to be addressed in the v14 release

### user_id missing on `transaction` table

Invenio-app-rdm has contained this setting for a long time:

```python
# Disable logging user information in SQLAlchemy-Continuum. This setting is not
# documented on purpose, since we don't want administrators to be aware of the
# setting.
DB_VERSIONING_USER_MODEL = None
```

Now, here is how it is handled:

1. In [invenio-db](https://github.com/inveniosoftware/invenio-db/blob/master/invenio_db/ext.py#L228), if the `DB_VERSIONING_USER_MODEL` setting is not in `app.config`, an attempt is made to determine whether the `invenio-accounts` package is installed, and if so, its `User` model is used as the `DB_VERSIONING_USER_MODEL`. If the `DB_VERSIONING_USER_MODEL` setting is present in `app.config`, it is used as-is. This means that, at the DB level, the user **is not logged** for invenio-app-rdm.

2. In [invenio-accounts](https://github.com/inveniosoftware/invenio-accounts/blob/master/invenio_accounts/alembic/9848d0149abd_create_accounts_tables.py#L82), there previously was a piece of code that always added a `user_id` column to the `transaction` table when creating accounts tables.

To align this with the handling in `invenio-db`, a condition has been added requiring `DB_VERSIONING_USER_MODEL` either not to be present in `app.config` or to be set to a class; only then is the `user_id` column added to `transaction`.

The problem now is that if a repository was generated before this change (v13 and earlier), the `transaction` table already has a `user_id` column, so the database has an additional field and is inconsistent with the actual model.

```
- ('remove_index', Index('ix_transaction_user_id', Column('user_id', INTEGER(), table=<transaction>)))
- ('remove_fk',
   ForeignKeyConstraint(<sqlalchemy.sql.base.ReadOnlyColumnCollection object at 0x10be36e30>, None, name='fk_transaction_user_id_accounts_user', table=Table('transaction', MetaData(), Column('user_id', NullType(), ForeignKey('accounts_user.id'), table=<transaction>), schema=None)))
- ('remove_column',
   None,
   'transaction',
   Column('user_id', INTEGER(), ForeignKey('accounts_user.id'), ForeignKey('accounts_user.id'), table=<transaction>))
```

See below for the priority.

### `uidx_communities_files_id_key` - index does not exist, `ix_communities_files_record_id`, `uidx_communities_files_record_id_key` - index exists

The index has been silently dropped without generating a migration. In v14 a migration has been added.
If a v13 is installed from the sources, the index is missing and the v14 migration will fail.

Christoph's change in https://github.com/inveniosoftware/invenio-communities/pull/1399/changes resolves this issue.

**Priority A:** needs to be addressed in the v14 release

### `uidx_rdm_drafts_files_id_key` - index does not exist

The index has been silently dropped without generating a migration. In v14 a migration has been added.
If a v13 is installed from the sources, the index is missing and the v14 migration will fail.

Christoph's change in https://github.com/inveniosoftware/invenio-rdm-records/pull/2387/changes does the trick.

**Priority A:** needs to be addressed in the v14 release

### Different model and alembic after the migration

The following table shows the number of Alembic diffs after import into v14 for different v13 installation scenarios:

| Date | Original/Create | Original/Alembic | Upgraded/Create | Upgraded/Alembic |
|------|------------------|-------------------|------------------|-------------------|
| 2025-08-01 | 1 | 3 | 1 | 3 |
| 2025-09-01 | 1 | 3 | 1 | 3 |
| 2025-10-01 | 1 | 3 | 1 | 3 |
| 2025-11-01 | 1 | 3 | 1 | 3 |
| 2025-12-01 | 1 | 3 | 1 | 3 |
| 2026-01-01 | 1 | 3 | 1 | 3 |
| 2026-02-01 | 1 | 3 | 1 | 3 |
| 2026-03-01 | 1 | 3 | 1 | 3 |
| 2026-04-01 | 1 | 3 | 1 | 3 |
| 2026-05-01 | 1 | 3 | 1 | 3 |
| 2026-06-01 | 1 | 3 | 1 | 3 |

#### `system_created`

This is caused by inconsistent migrations and codebase in invenio-oaiserver. 
Migrations for a long time had server_default, the model did not. It was
fixed 2 month ago in 
https://github.com/inveniosoftware/invenio-oaiserver/commit/d2faa0d780a6cbcdf1e9fea4375e75176a68863e

**Suggestion:** add the server default to the pre-migration script - it is default so should be safe.

**Priority B:** we could create a "fixup" manual migration in invenio-jobs, should be done soon.
**Edit** Done in [https://github.com/inveniosoftware/invenio-app-rdm/pull/3511](https://github.com/inveniosoftware/invenio-app-rdm/pull/3511)

#### `transaction`

If the repository was started with a migration-based export (`original-alembic`), 
the `transaction` table has a `user_id` column that is not used. See the following diff:

```
ALEMBIC_DIFF_COUNT:3
- ('remove_index', Index('ix_transaction_user_id', Column('user_id', INTEGER(), table=<transaction>)))
- ('remove_fk',
   ForeignKeyConstraint(<sqlalchemy.sql.base.ReadOnlyColumnCollection object at 0x1162cae30>, None, name='fk_transaction_user_id_accounts_user', table=Table('transaction', MetaData(), Column('user_id', NullType(), ForeignKey('accounts_user.id'), table=<transaction>), schema=None)))
- ('remove_column',
   None,
   'transaction',
   Column('user_id', INTEGER(), ForeignKey('accounts_user.id'), ForeignKey('accounts_user.id'), table=<transaction>))
```

**Suggestion:** remove the `user_id` column inside the pre-migration script, if the values in the column are all nulls. 
If not, emit a warning.

**Priority A:** do it in the pre-migration script to clean things up. This is too awkward to do it in synthetic migration step (where to put it so that it is called in the right order). Done in [https://github.com/inveniosoftware/invenio-app-rdm/pull/3511](https://github.com/inveniosoftware/invenio-app-rdm/pull/3511)

No issues identified with PR 3511 - alembic clean afterwards.

### Differences between repositories created in a different way


All 44 export directories have a `db_structure_v14.json` present, but it is **not** identical across all of them. Here are the differences with suggestions for fixing them:

#### `accounts_role_id_seq`

`accounts_role_id_seq` sequence exists only in the **alembic** variant. [f2522cdd5fcd_change_accountsrole_primary_key_to_string.py](https://github.com/inveniosoftware/invenio-accounts/blob/master/invenio_accounts/alembic/f2522cdd5fcd_change_accountsrole_primary_key_to_string.py) changes `accounts_role.id` from Integer to String and clears its `server_default`, but never drops the now-orphaned sequence — so instances that ran this migration keep `accounts_role_id_seq` around. A fresh `db create` build from the current model ([models.py](https://github.com/inveniosoftware/invenio-accounts/blob/master/invenio_accounts/models.py#L79), `Role.id = db.Column(db.String(80), ...)`) never creates the sequence in the first place, since the column has always been a plain string there.

**Suggestion:** Modify the alembic migration script to drop `accounts_role_id_seq` if it exists. Add a fix to the pre-migration script to drop the sequence as well.

**Priority B:** we could create a "fixup" manual migration in invenio-accounts

#### `ck_communities_members_user_or_group`

The check constraint `ck_communities_members_user_or_group` exists only in `create`. It's declared on `MemberModel.__table_args__` in [models.py](https://github.com/inveniosoftware/invenio-communities/blob/master/invenio_communities/members/records/models.py#L139-L143), but the migration that creates the table, [fbe746957cfc_create_member_tables.py](https://github.com/inveniosoftware/invenio-communities/blob/master/invenio_communities/alembic/fbe746957cfc_create_member_tables.py), never adds it — the alembic upgrade path is simply missing a constraint that model-based creation includes.

**Suggestion:** Add a new alembic migration to v14 that adds the `ck_communities_members_user_or_group` constraint if it does not already exist. Check if constraints are correctly tested in alembic test context - seems that this constraint is not tested in the test suite.

**Priority B:** we could create a "fixup" manual migration in invenio-communities. 

#### Bad constraint/index naming in jobs

Constraint/index naming differs: `pk_jobs_job`/`pk_jobs_run`/`fk_jobs_run_started_by_id_accounts_user` (create) vs. `pk_job`/`pk_run`/`fk_run_started_by_id_accounts_user` (alembic). The tables were originally named `job`/`run`, with the `started_by` FK named `fk_run_started_by_id_accounts_user`, in [356496a01197_create_invenio_jobs_tables.py](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/alembic/356496a01197_create_invenio_jobs_tables.py). They were later renamed to `jobs_job`/`jobs_run` by [1f896f6990b8_update_jobs_module_table_names.py](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/alembic/1f896f6990b8_update_jobs_module_table_names.py), but that migration only recreates the constraints it explicitly touches (`fk_run_job_id_job` → `fk_jobs_run_job_id_jobs_job`) and leaves the primary keys and the `started_by` FK under their pre-rename names. `db create` instead builds straight from [models.py](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/models.py) (`Job`, `__tablename__ = "jobs_job"` at [line 50](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/models.py#L50); `Run`, `__tablename__ = "jobs_run"` at [line 135](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/models.py#L135)), producing PK/FK names consistent with the current table names.

**Suggestion:** add `ALTER TABLE RENAME INDEX`/`ALTER TABLE RENAME CONSTRAINT` both to the [1f896f6990b8_update_jobs_module_table_names.py](https://github.com/inveniosoftware/invenio-jobs/blob/master/invenio_jobs/alembic/1f896f6990b8_update_jobs_module_table_names.py) and to the pre-migration script.

**Priority B:** we could create a "fixup" manual migration in invenio-jobs. 


## After import differences script

```bash
cd /Users/m/temp/test-migration/exports
for d in invenio-*/; do
  f="$d/db_structure_v14.json"
  if [ -f "$f" ]; then
    h=$(sha256sum "$f" | cut -d' ' -f1)
    echo "$h  $d"
  else
    echo "MISSING  $d"
  fi
done | sort
```

## Does `alembic_test_context()` catch constraint name and definition differences?

== Claude analysis ==

Checked `alembic_test_context()` in `v14-patches/invenio-db/invenio_db/utils.py:109-125` and traced what `ext.alembic.compare_metadata()` does with it, by reading Alembic's own autogenerate comparators in `t14/.venv/lib/python3.14/site-packages/alembic/autogenerate/compare/`. Short answer: **it's inconsistent — some constraint types are matched by name+definition, others aren't compared at all.**

### What `alembic_test_context()` actually configures

```python
return {
    "transaction_per_migration": True,
    "include_object": include_object,       # only excludes one specific index
    "compare_server_default": True,         # turns on server_default diffing
}
```

It doesn't touch constraint comparison directly — that behavior comes from Alembic's built-in `compare/` comparators, which register themselves regardless of this context:

| Constraint type | Comparator | Matched by | Detects name changes? | Detects definition changes? |
|---|---|---|---|---|
| Index / unique constraint | `_compare_indexes_and_uniques` (`compare/constraints.py:53`) | **name** (dict keyed on `metadata_names`/`conn_names`, lines 200-220) | **Yes** — a name mismatch alone is reported as drop+add | Yes, via `compare_to_reflected()` (line 413) once names match |
| Foreign key | `_compare_foreign_keys` (`compare/constraints.py:626`) | **structural signature** (source cols + referred table/cols + on-delete/on-update; lines 671-689) | **No** — the code even says so explicitly: *"so far it appears we don't need to do this by name at all. SQLite doesn't preserve constraint names anyway"* (line 727-728) | Yes, since the signature itself encodes the referenced columns/behavior |
| Primary key | — | — | **No comparator registered at all** (no `primary_key` hits anywhere in `alembic/autogenerate/compare/`) | **No** |
| Check constraint | — | — | **No comparator registered at all** (no `CheckConstraint` references in `compare/`) | **No** |
| Column server default | `_compare_server_default` (`compare/server_defaults.py`) | column name | n/a | Yes, and only because `compare_server_default=True` is set — otherwise off by default |

### Why this matches what we found in the exports

This directly explains the earlier `create` vs. `alembic` divergences:

- **`pk_jobs_job` vs `pk_job`** (primary key rename) → invisible to `compare_metadata()`. Primary keys aren't compared, and Postgres's reflected `get_indexes()` excludes the PK-backing index, so it never even reaches the index comparator.
- **`fk_jobs_run_started_by_id_accounts_user` vs `fk_run_started_by_id_accounts_user`** (FK rename, same columns/target) → invisible too, since FKs are matched by structural signature, not name.
- **`ck_communities_members_user_or_group`** (check constraint present only in `create`) → invisible; check constraints have no comparator at all. This is why it never showed up as one of the "40"/"39" alembic diffs in the earlier table, even though it's a real schema difference.
- **`oaiserver_set.system_created` server_default** (`null` vs `"false"`) → **is** caught, precisely because `compare_server_default=True` is explicitly set in `alembic_test_context()`.

### Conclusion

`test_alembic`, using this context, reliably tests **index/unique-constraint names and definitions**, and **FK/column definitions and server defaults**, but it is structurally blind to **primary key** and **check constraint** naming or presence/absence — those need a separate check (e.g. a `db_signature`/`db_structure_*.json` comparison) since Alembic's autogenerate simply doesn't look at them.
