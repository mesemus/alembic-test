import psycopg


def create_db_signature(host: str, port: int, user: str, password: str, database: str) -> dict:
    """Connects to a PostgreSQL database and returns a JSON-serializable snapshot of its
    structure: for each table, its columns (type, nullability, server default), its
    constraints and its indexes, plus the database's sequences.
    """
    with psycopg.connect(host=host, port=port, user=user, password=password, dbname=database) as conn:
        with conn.cursor() as cur:
            table_names = _fetch_table_names(cur)
            columns = _fetch_columns(cur)
            constraints = _fetch_constraints(cur)
            indexes = _fetch_indexes(cur)
            sequences = _fetch_sequences(cur)

    tables: dict[str, dict] = {
        table_name: {"columns": {}, "constraints": {}, "indexes": {}} for table_name in table_names
    }

    for table_name, column_name, data_type, nullable, server_default in columns:
        tables[table_name]["columns"][column_name] = {
            "type": data_type,
            "nullable": nullable,
            "server_default": server_default,
        }

    for table_name, constraint_name, constraint_type, definition in constraints:
        tables[table_name]["constraints"][constraint_name] = {
            "type": constraint_type,
            "definition": definition,
        }

    for table_name, index_name, definition in indexes:
        tables[table_name]["indexes"][index_name] = {"definition": definition}

    return {
        "tables": tables,
        "sequences": {
            name: {
                "data_type": data_type,
                "start_value": start_value,
                "min_value": min_value,
                "max_value": max_value,
                "increment_by": increment_by,
                "cycle": cycle,
            }
            for name, data_type, start_value, min_value, max_value, increment_by, cycle in sequences
        },
    }


def _fetch_table_names(cur) -> list[str]:
    cur.execute(
        """
        SELECT table_name
        FROM information_schema.tables
        WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
        """
    )
    return [row[0] for row in cur.fetchall()]


def _fetch_columns(cur) -> list[tuple]:
    cur.execute(
        """
        SELECT
            c.table_name,
            c.column_name,
            CASE
                WHEN c.data_type IN ('ARRAY', 'USER-DEFINED') THEN c.udt_name
                WHEN c.character_maximum_length IS NOT NULL
                    THEN c.data_type || '(' || c.character_maximum_length || ')'
                WHEN c.data_type = 'numeric' AND c.numeric_precision IS NOT NULL
                    THEN c.data_type || '(' || c.numeric_precision || ',' || COALESCE(c.numeric_scale, 0) || ')'
                ELSE c.data_type
            END AS full_type,
            c.is_nullable = 'YES' AS nullable,
            c.column_default
        FROM information_schema.columns c
        WHERE c.table_schema = 'public'
        """
    )
    return cur.fetchall()


def _fetch_constraints(cur) -> list[tuple]:
    cur.execute(
        """
        SELECT
            rel.relname AS table_name,
            con.conname AS constraint_name,
            CASE con.contype
                WHEN 'p' THEN 'primary_key'
                WHEN 'f' THEN 'foreign_key'
                WHEN 'u' THEN 'unique'
                WHEN 'c' THEN 'check'
                WHEN 'x' THEN 'exclusion'
                ELSE con.contype::text
            END AS constraint_type,
            pg_get_constraintdef(con.oid) AS definition
        FROM pg_constraint con
        JOIN pg_class rel ON rel.oid = con.conrelid
        JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
        WHERE nsp.nspname = 'public'
        """
    )
    return cur.fetchall()


def _fetch_indexes(cur) -> list[tuple]:
    cur.execute(
        """
        SELECT tablename, indexname, indexdef
        FROM pg_indexes
        WHERE schemaname = 'public'
        """
    )
    return cur.fetchall()


def _fetch_sequences(cur) -> list[tuple]:
    cur.execute(
        """
        SELECT sequencename, data_type, start_value, min_value, max_value, increment_by, cycle
        FROM pg_sequences
        WHERE schemaname = 'public'
        """
    )
    return cur.fetchall()
