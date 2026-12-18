import os
from collections import defaultdict

from db import get_connection


def text(value):
    """information_schema can return bytes; turn them into normal text."""
    if isinstance(value, (bytes, bytearray)):
        return value.decode()
    return value


def get_inventory(conn, schema):
    """Return {table_name: [(column, type, key), ...]} for one database."""
    query = """
        SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE, COLUMN_KEY
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = %s
        ORDER BY TABLE_NAME, ORDINAL_POSITION
    """
    cursor = conn.cursor()
    cursor.execute(query, (schema,))
    tables = defaultdict(list)
    for table, column, col_type, key in cursor.fetchall():
        tables[text(table)].append((text(column), text(col_type), text(key)))
    cursor.close()
    return tables


def main():
    schema = os.environ["DB_NAME"]
    conn = get_connection()
    tables = get_inventory(conn, schema)
    conn.close()

    column_count = 0
    for table, columns in tables.items():
        print(table)
        for name, col_type, key in columns:
            print(f"  {name:<16}{col_type:<16}{key}")
            column_count += 1
        print()

    print(f"{len(tables)} tables, {column_count} columns")


if __name__ == "__main__":
    main()