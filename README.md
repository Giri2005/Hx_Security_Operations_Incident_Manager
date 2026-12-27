# Security Operations Incident and Vulnerability Manager

### Console-Based Security Operations Management System

This project is a console-based application for managing IT assets, vulnerabilities, security findings, incidents, analyst assignments, incident actions and remediation tasks.

## Project Objectives

- Maintain IT assets and their business criticality.
- Record vulnerabilities and link them to affected assets.
- Calculate finding risk using vulnerability severity and asset criticality.
- Raise incidents, assign analysts and record incident actions.
- Track remediation tasks and their completion.
- Generate reports for open findings, riskiest assets and analyst workloads.

## Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Python |
| Primary Database | Microsoft SQL Server |
| Secondary Database | MongoDB (activity log, Python track requirement) |
| Database Connectivity | pyodbc / PyMongo |
| Testing | unittest |
| Version Control | Git and GitHub |

## Project Structure

```text
Hx_Security_Operations_Incident_Manager/
│
└── SecurityOperations/
    ├── dao/
    ├── database/
    │   ├── Schema.sql
    │   ├── Feed.sql
    │   ├── Checks.sql
    │   ├── Reports.sql
    │   ├── Transactions.sql
    │   ├── Database_Design.md
    │   └── Data_Dictionary.md
    ├── ER_Diagram/
    │   └── SecurityOperations_ER_Diagram.mmd
    ├── entity/
    ├── exception/
    ├── main/
    ├── tests/
    └── util/
```

## Database Design

The SQL Server database is named `SecurityOperationsDB` and contains seven required entities:

1. Asset
2. Vulnerability
3. Finding
4. Incident
5. Analyst
6. IncidentAction
7. RemediationTask

`Finding` is the junction table that resolves the many-to-many relationship between `Asset` and `Vulnerability`.

## Database Files

| File | Description |
|---|---|
| `Schema.sql` | Creates the database, tables, keys and constraints. |
| `Feed.sql` | Inserts sample records into the tables. |
| `Checks.sql` | Verifies row counts, relationships and constraints. |
| `Reports.sql` | Creates the reporting view and executes reports R1–R3. |
| `Transactions.sql` | Demonstrates multi-table transactions with COMMIT and ROLLBACK. |
| `Database_Design.md` | Explains the database structure and relationships. |
| `Data_Dictionary.md` | Describes table columns, data types and keys. |

## Database Execution Order

Open the scripts in SQL Server Management Studio and execute them in this order on a fresh database:

1. `Schema.sql`
2. `Feed.sql`
3. `Checks.sql`
4. `Reports.sql`
5. `Transactions.sql`

Run `Schema.sql` and `Feed.sql` only once on a fresh database unless you intentionally reset the database. `Checks.sql`, `Reports.sql` and `Transactions.sql` can be rerun.

## Business Rules

- The same vulnerability cannot be linked more than once to the same asset.
- An incident cannot be closed while its remediation tasks remain open.
- An analyst cannot have more than five open incidents assigned.
- A critical incident that is not acknowledged within 15 minutes must be escalated.

The application-level rules will be enforced in the Python service layer in the later sprint. Database constraints enforce data integrity; they do not by themselves implement time-based escalation or analyst workload logic.

## Sprint Development

The project follows an incremental Agile development approach.

- Sprint 1 – Database Foundation and Domain Model.
- Sprint 2 – Data Access and Business Logic.
- Sprint 3 – Console Application, Testing and Final Documentation.

## Repository

GitHub: https://github.com/Giri2005/Hx_Security_Operations_Incident_Manager

Project: Security Operations Incident and Vulnerability Manager
Developer: Giri N
