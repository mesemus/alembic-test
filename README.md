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


## Problems & Solutions - Imports

### Server default in invenio-jobs

There is a pending https://github.com/inveniosoftware/invenio-jobs/pull/140/changes which needs to be applied otherwise
the v14 has sources inconsistent with the alembic migrations.

### user_id missing on transaction table

Invenio-app-rdm for a long time contains this setting:

```python
# Disable logging user information in SQLAlchemy-Continuum. This setting is not
# documented on purpose, since we don't want administrators to be aware of the
# setting.
DB_VERSIONING_USER_MODEL = None
```

which disables 

```
- ('remove_index', Index('ix_transaction_user_id', Column('user_id', INTEGER(), table=<transaction>)))
- ('remove_fk',
   ForeignKeyConstraint(<sqlalchemy.sql.base.ReadOnlyColumnCollection object at 0x10be36e30>, None, name='fk_transaction_user_id_accounts_user', table=Table('transaction', MetaData(), Column('user_id', NullType(), ForeignKey('accounts_user.id'), table=<transaction>), schema=None)))
- ('remove_column',
   None,
   'transaction',
   Column('user_id', INTEGER(), ForeignKey('accounts_user.id'), ForeignKey('accounts_user.id'), table=<transaction>))
```
