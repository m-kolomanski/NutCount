---
name: db-migration
description: Rules for changing the NutCount database schema so that users can roll back to an older version. Use for any schema change.
---
# Database migrations

Users can return to an older app version and keep their data, so older code must be able to open a newer database.

1. Changes only add. Allowed: new tables, and new columns that are nullable or have a default. Not allowed: renaming, removing or changing the meaning of a column.
2. Each migration has the next number, runs in a transaction and is recorded in `PRAGMA user_version`.
3. Never edit a released migration. Add a new one.
4. Back up the database before migrating, using SQLite's backup function rather than copying an open file.
5. If the database is newer than the app, open it without migrating and leave `user_version` unchanged.
6. Name the columns in every `INSERT` and `SELECT`, so that added columns do not break older code.

If a change cannot follow rule 1, stop and tag `@m-kolomanski` in the issue.
