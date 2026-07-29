# Entity-Relationship Overview

## Entities and Relationships

- **Departments** (1) ── (many) **Doctors**
  A department has many doctors; each doctor belongs to one department.

- **Doctors** (1) ── (many) **Appointments**
  A doctor can have many appointments; each appointment is with one doctor.

- **Patients** (1) ── (many) **Appointments**
  A patient can have many appointments over time; each appointment belongs to one patient.

- **Appointments** (1) ── (many) **Prescriptions**
  Each appointment may result in one or more prescriptions.

- **Appointments** (1) ── (1) **Billing**
  Each completed appointment generates one bill.

- **Patients** (1) ── (many) **Billing**
  A patient can have multiple bills across different appointments.

## Text Diagram

```
Departments ──< Doctors ──< Appointments >── Patients
                                │
                    ┌───────────┴───────────┐
                    │                       │
              Prescriptions              Billing
```
