# Hospital Patient Management System

A relational database system for managing hospital operations — patients, doctors, appointments, prescriptions, and billing — built on Microsoft SQL Server with a Python CLI front-end.

## Overview

This project models a hospital's core operations as a normalized relational schema, with a set of analytical SQL queries and stored procedures for common tasks (scheduling, billing summaries, doctor workload), plus a simple Python CLI to interact with the database without writing raw SQL each time.

## Features

- Fully normalized relational schema (3NF) covering patients, doctors, departments, appointments, prescriptions, and billing
- Stored procedures for common operations (book appointment, discharge patient, generate bill)
- Analytical queries: department-wise patient load, doctor appointment counts, revenue by month, frequently prescribed medicines
- Python CLI for adding patients, booking appointments, and viewing reports
- Sample seed data for testing

## Tech Stack

| Component     | Tool             |
|----------------|------------------|
| Database       | Microsoft SQL Server |
| Backend        | Python (pyodbc)  |
| Query Language | T-SQL            |

## Project Structure

```
hospital-patient-management-system/
├── schema/
│   ├── 01_create_tables.sql       # Table definitions + constraints
│   └── 02_seed_data.sql            # Sample data for testing
├── queries/
│   ├── stored_procedures.sql       # Reusable stored procedures
│   └── analytical_queries.sql      # Reporting/analytics queries
├── app/
│   ├── db_connection.py            # DB connection helper
│   └── cli.py                       # Command-line interface
├── docs/
│   └── er_diagram.md               # Entity-relationship description
├── requirements.txt
└── README.md
```

## Database Schema

- **Departments** — id, name, location
- **Doctors** — id, name, specialization, department_id
- **Patients** — id, name, dob, gender, contact_number, address
- **Appointments** — id, patient_id, doctor_id, appointment_date, status
- **Prescriptions** — id, appointment_id, medicine_name, dosage, duration_days
- **Billing** — id, patient_id, appointment_id, amount, payment_status, billing_date

See `docs/er_diagram.md` for relationships.

## Getting Started

### Prerequisites

- Microsoft SQL Server (Express edition works fine)
- Python 3.9+
- ODBC Driver 17+ for SQL Server

### Setup

1. Run the schema and seed scripts in SQL Server Management Studio (or `sqlcmd`):
```sql
:r schema/01_create_tables.sql
:r schema/02_seed_data.sql
```

2. Install Python dependencies:
```bash
pip install -r requirements.txt
```

3. Update the connection string in `app/db_connection.py` with your server name and credentials.

4. Run the CLI:
```bash
python app/cli.py
```

## Sample Analytical Queries

Included in `queries/analytical_queries.sql`:
- Total patients treated per department
- Doctor-wise appointment counts for the current month
- Monthly revenue summary from billing
- Most frequently prescribed medicines

## Author

**Abhiram Vasadi**
[GitHub](https://github.com/abhi7217) · [LinkedIn](https://linkedin.com/in/abhiramvasadi)
