# Schema Linter

A tool that reads a MySQL database's structure and flags design problems, such as tables without primary keys or money stored as FLOAT.

**Status:** just started. Rules and usage will be added as I build them.

## Planned checks
- Table has no primary key
- Column named *_id with no foreign key or no index
- FLOAT or DOUBLE used for money
- List stored in one column
- Redundant index
- Orphan table

## Built with
Python 3 and MySQL
