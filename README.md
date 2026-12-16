# DBMS Practicals

MySQL Workbench-compatible SQL programs for the DBMS practicals.

## Structure

- `pr 1/` — Practical 1 has two separate programs:
  - `college_management.sql`
  - `online_banking.sql`
- `pr 2.sql` through `pr 10.sql` — one SQL program per practical.

## Running the programs

1. Open MySQL Workbench and connect to your MySQL server.
2. Open the required `.sql` file in a SQL editor tab.
3. Execute the script using the lightning-bolt button or **Ctrl+Shift+Enter**.
4. Check the Action Output and Result Grid.

## Notes

- These scripts create their own databases. If a database already exists, `CREATE DATABASE` may report an error. Use a fresh schema or carefully remove the old one before rerunning; dropping a schema deletes its data.
- Practical 8 requires an account with administrative privileges and MySQL 8.0+ role support.
- Practical 9's backup and recovery steps are performed through **Server > Data Export** and **Server > Data Import** in MySQL Workbench; they are not transaction SQL statements.
- MySQL does not provide a native `FULL OUTER JOIN`; Practical 6 demonstrates it using `LEFT JOIN` + `RIGHT JOIN` with `UNION`.
