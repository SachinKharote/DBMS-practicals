# DBMS Practicals

MySQL Workbench-compatible SQL programs for the DBMS practicals.

## Practical 1 — E-R Modeling and Relational Mapping

The question requires two different scenarios. The two assignments are:

1. College Management System
2. Online Banking System

Each assignment includes the E-R entities and attributes, relationship cardinalities, relational mapping, SQL table creation, sample records, and verification queries.

### Assignment 1A: College Management System

```mermaid
erDiagram
    DEPARTMENT ||--o{ STUDENT : has
    STUDENT ||--o{ ENROLLMENT : makes
    COURSE ||--o{ ENROLLMENT : includes
    DEPARTMENT {
        int dept_id PK
        varchar dept_name
    }
    STUDENT {
        int student_id PK
        varchar student_name
        int dept_id FK
    }
    COURSE {
        int course_id PK
        varchar course_name
    }
    ENROLLMENT {
        int student_id PK, FK
        int course_id PK, FK
    }
```

Relational mapping:
- DEPARTMENT(dept_id **PK**, dept_name)
- STUDENT(student_id **PK**, student_name, dept_id **FK**)
- COURSE(course_id **PK**, course_name)
- ENROLLMENT(student_id **PK/FK**, course_id **PK/FK**)

Department–Student is 1:M. Student–Course is M:N and is implemented through the associative relation ENROLLMENT.

### Assignment 1B: Online Banking System

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : owns
    ACCOUNTS ||--o{ TRANSACTIONS : has
    CUSTOMERS {
        int customer_id PK
        varchar name
        varchar email
    }
    ACCOUNTS {
        int account_id PK
        int customer_id FK
        decimal balance
    }
    TRANSACTIONS {
        int transaction_id PK
        int account_id FK
        decimal amount
        varchar type
        timestamp timestamp
    }
```

Relational mapping:
- CUSTOMERS(customer_id **PK**, name, email)
- ACCOUNTS(account_id **PK**, customer_id **FK**, balance)
- TRANSACTIONS(transaction_id **PK**, account_id **FK**, amount, type, timestamp)

Customer–Account is 1:M. Account–Transaction is 1:M.

## Repository structure

- `pr 1/` — two separate scenario programs:
  - `college_management.sql`
  - `online_banking.sql`
- `pr 2.sql` through `pr 10.sql` — one SQL program per practical.

## Running the programs

1. Open MySQL Workbench and connect to your MySQL server.
2. Open the required `.sql` file in a SQL editor tab.
3. Execute the script using the lightning-bolt button or **Ctrl+Shift+Enter**.
4. Check the Action Output and Result Grid.

## Notes

- Practical 1 scripts create their own databases and include sample data and verification queries. If rerunning, existing table names may already exist; use a fresh schema or remove the old schema only if you are sure its data can be deleted.
- Practical 8 requires an account with administrative privileges and MySQL 8.0+ role support.
- Practical 9's backup and recovery steps are performed through **Server > Data Export** and **Server > Data Import** in MySQL Workbench; they are not transaction SQL statements.
- MySQL does not provide a native `FULL OUTER JOIN`; Practical 6 demonstrates it using `LEFT JOIN` + `RIGHT JOIN` with `UNION`.
