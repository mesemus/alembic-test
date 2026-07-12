# Migration v13 -> v14 tests

## Methodology

A v13 repository has been generated but not installed. The tests are split into export from v13 part and import into v14 part.

### Export from v13

We try to simulate a real-world v13 repository that was installed somewhen between August 2025 and June 2026. To do so,
we freeze the actual dependencies to get a list of packages and then on pypi find out which version of the package was
available at the time. Then the Pipfile is modified to include the versions of the packages. We do not use '==' operator
to pin the packages to a specific version, but rather use '<=' operator to allow for slight version incompatibilities.

Then we simulate different scenarios how the v13 repository was installed and used over time.

At the end of each scenario, we check if the source models are consistent with the alembic state.

#### Scenario 1: Regular installation

In this scenario, we simulate a regular installation of the v13 repository, that is `invenio db init create` as if it was called from `invenio-cli`. We keep the repository as-is, without any modifications - that is, user has not upgraded the repository to a newer set of v13 libraries.

#### Scenario 2: Regular installation + subsequent upgrade

We install as in Scenario 1, but then upgrade the repository to a newer set of v13 libraries. To do so, after the initial installation we replace Pipfile with the original Pipfile from the actual v13 repository and then lock & sync the dependencies. After that, `invenio alembic upgrade heads` is run to upgrade the database schema to the latest version.

#### Scenario 3: Alembic installation

In this scenario we start from an empty database (`invenio db init`) and then run `invenio alembic upgrade heads` to upgrade the database schema to the latest version. This might somewhat simulate the path that the user has upgraded from RDM 12 to v13 and then not upgrade to the latest v13 releases.

#### Scenario 4: Alembic installation + subsequent upgrade

As in Scenario 3, but the repository is then upgraded the same way as in #2.


### Imports to v14

To import data to v14, we have an installed rc2 of RDM14. Then we empty the database, use psql to import the exported data, run the pre-migration script and subsequently run `invenio alembic upgrade heads` to upgrade the database schema to the latest version. We do not run any data migrations as the database is empty. Then we check that the alembic state in the database is consistent with the codebase and there are no ungenerated/unapplied migrations.

## Problems & Solutions - Exports

### Invalid alembic order on v13 install & upgrade

During the export phase, there is a problem with alembic being applied in incorrect order (foreign keys point to a column that is changing a type, which causes the constraint to be violated and migration to fail).

We overcome that by forcing alembic to run in a specific order that will at first drip the foreign key, and after that change the column type and re-create the foreign key:

```bash
pipenv run invenio alembic upgrade fbe746957cfc
pipenv run invenio alembic upgrade heads
```

This ensures that invenio can be installed via alembic/upgraded to the latest v13 release.

### Inconsistent stagte between database, alembic files and python model

The following table shows the number of alembic diffs between the database and the python model
for different installation scenarios. Star means that a stamp had to be applied as no alembic_version
was generated during the initialization.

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
| `rdm_drafts_files`, `rdm_drafts_media_files`, `rdm_records_files`, `rdm_records_media_files` + their `*_version` tables | Same index restructuring as communities_files, repeated per table (15); several version-table columns changed nullability (10) |
| `oaiserver_set` | Column default value changed — 1 |
| `rdm_records_secret_links` | Column default value changed — 2 |
| `transaction` | Column removed (`user_id`), along with its foreign key and index — 3 |

Note: transaction is a problem, more details below

#### db create-initiated instance differences

| Affected tables | Type of difference |
|---|---|
| `files_object` | Partial unique index missing `ix_uq_partial_files_object_is_head` on bucket_id+key |


## Problems & Solutions - Imports

### Server default in invenio-jobs

There is a pending https://github.com/inveniosoftware/invenio-jobs/pull/140/changes which needs to be applied otherwise
the v14 has sources inconsistent with the alembic migrations. There is also https://github.com/inveniosoftware/invenio-db/pull/216
which enables server-side default validation in all tests that use test_alembic_context.

### user_id missing on transaction table

Invenio-app-rdm has contained this setting for a long time:

```python
# Disable logging user information in SQLAlchemy-Continuum. This setting is not
# documented on purpose, since we don't want administrators to be aware of the
# setting.
DB_VERSIONING_USER_MODEL = None
```

Now let's see how it is handled:

1. In [invenio-db](https://github.com/inveniosoftware/invenio-db/blob/master/invenio_db/ext.py#L228), if the `DB_VERSIONING_USER_MODEL` setting is not in the app.config, we try to find out if invenio-accounts package is installed and if so, it's `User` model is used as the `DB_VERSIONING_USER_MODEL`. If the `DB_VERSIONING_USER_MODEL` setting is present in the app.config, we use it as-is. This means, that on the db-level, the user **is not logged** for invenio-app-rdm.

2. In [invenio-accounts](https://github.com/inveniosoftware/invenio-accounts/blob/master/invenio_accounts/alembic/9848d0149abd_create_accounts_tables.py#L82) previously there was a piece of code to always add a `user_id` column to the `transaction` table when creating accounts tables.

To fix it against the handling in invenio-db, I've added a condition that `DB_VERSIONING_USER_MODEL` must not be in the `app.config` or it must be set to a class - and only then user_id column is added to the `transaction`.

Now, the problem is that if a repository has been generated prior this change (v13 and before), the `transaction` table already has a `user_id` column, so the db has additional field and is inconsistent with the actual model.

```
- ('remove_index', Index('ix_transaction_user_id', Column('user_id', INTEGER(), table=<transaction>)))
- ('remove_fk',
   ForeignKeyConstraint(<sqlalchemy.sql.base.ReadOnlyColumnCollection object at 0x10be36e30>, None, name='fk_transaction_user_id_accounts_user', table=Table('transaction', MetaData(), Column('user_id', NullType(), ForeignKey('accounts_user.id'), table=<transaction>), schema=None)))
- ('remove_column',
   None,
   'transaction',
   Column('user_id', INTEGER(), ForeignKey('accounts_user.id'), ForeignKey('accounts_user.id'), table=<transaction>))
```
