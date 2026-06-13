# Clinic Management System — SQL Database Design

> A fully normalised relational database for a fictional private clinic,
> demonstrating database design, SQL querying, and business data modelling.

---

## Project Overview

This project designs and implements a complete **Clinic Management System**
database for Zondi Health Clinic — a fictional private clinic in South Africa.
Starting from scratch, the project covers entity relationship design, schema
creation, sample data insertion, and 10 analytical SQL queries answering
real business questions.

This demonstrates core skills required for Business Analyst, Systems Analyst,
and Data roles — understanding business requirements, translating them into
a data model, and extracting insights through SQL.

---

## Database Schema

### Tables

| Table | Description | Key Fields |
|---|---|---|
| `patients` | Patient demographics and registration | patient_id, medical_aid |
| `doctors` | Doctor profiles and specialisations | doctor_id, specialisation |
| `appointments` | Scheduled and completed visits | patient_id, doctor_id, status |
| `diagnoses` | Medical diagnoses per appointment | diagnosis_code, diagnosis_desc |
| `prescriptions` | Medications prescribed per diagnosis | medication_name, dosage |
| `billing` | Financial records per appointment | amount, paid, payment_method |

### Entity Relationships

patients ──< appointments >── doctors
│
▼
diagnoses
│
▼
prescriptions
appointments ──< billing

---

## Screenshots

### Database Schema Overview
![Schema](screenshots/schema_overview.png)

### Query Results
![Query Results](screenshots/query_results.png)

---

## SQL Queries

10 analytical queries covering key business operations:

| # | Query | Business Question |
|---|---|---|
| 1 | All patients | Who are our registered patients? |
| 2 | Appointment status summary | How many appointments completed vs cancelled? |
| 3 | Doctor workload | Which doctors have the most appointments? |
| 4 | Revenue summary | How much has been billed vs paid? |
| 5 | Payment method breakdown | How do patients prefer to pay? |
| 6 | Patient appointment history | What is each patient's visit history? |
| 7 | Diagnoses with prescriptions | What was prescribed per diagnosis? |
| 8 | Outstanding bills | Which patients have unpaid bills? |
| 9 | Most common diagnoses | What conditions are most frequently treated? |
| 10 | Monthly appointments trend | How do appointment volumes trend over time? |

See [`sql/clinic_queries.sql`](sql/clinic_queries.sql) for full query code.

---

## Key Findings from Sample Data

| Metric | Value |
|---|---|
| Total Patients | 8 |
| Total Doctors | 5 |
| Total Appointments | 12 |
| Completed Appointments | 9 (75%) |
| Total Billed | R8,350.00 |
| Total Paid | R6,650.00 |
| Outstanding | R1,700.00 |
| Most Common Payment | Medical Aid |

---

## Design Principles Applied

- **Normalisation** — data split across 6 tables to eliminate redundancy
- **Referential Integrity** — foreign keys enforce relationships between tables
- **Data Validation** — CHECK constraints on gender, status, payment method
- **Scalability** — AUTOINCREMENT primary keys support growth
- **Real SA Context** — South African names, medical aids, and addresses

---

## Repository Structure

clinic-db/
├── sql/
│   ├── schema.sql            # Table creation scripts
│   └── clinic_queries.sql    # 10 analytical queries
├── screenshots/
│   ├── schema_overview.png
│   └── query_results.png
└── README.md

---

## How to Run

1. Install [DBeaver](https://dbeaver.io/download/) (free)
2. Create a new SQLite connection
3. Run `sql/schema.sql` to create all tables
4. Insert sample data from the README or your own data
5. Run `sql/clinic_queries.sql` to see results

---

## Author

**Sithembele Zondi**
BCom IS&T · BCom in Information systems and technology — UKZN

- 📧 sithezondi19@gmail.com
- 🔗 [LinkedIn](https://www.linkedin.com/in/sithembele-zondi)
- 🐙 [GitHub](https://github.com/zondi11)