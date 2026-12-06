# Clinical Laboratory Operations and Test Turnaround Analytics

A database management and data analytics project using **PostgreSQL** and **Tableau Public** to explore synthetic clinical laboratory operations.

## Project Overview

This project demonstrates how relational database management and data visualization can be combined to analyze laboratory workflows.

The database manages information about laboratory technicians, diagnostic tests, specimens, test orders, and test results. SQL queries are used to analyze test volumes, technician workloads, order statuses, and test turnaround times.

## Project Objectives

- Design and implement a relational database using PostgreSQL.
- Create interconnected tables with primary and foreign key constraints.
- Insert and manage synthetic laboratory data.
- Perform SQL queries using JOINs, aggregate functions, GROUP BY, and date calculations.
- Calculate laboratory test turnaround times.
- Develop interactive visualizations and a dashboard using Tableau Public.

## Technologies Used

- **PostgreSQL** – Relational database management.
- **pgAdmin 4** – Database administration and SQL execution.
- **Tableau Public** – Data visualization and dashboard development.
- **SQL** – Data retrieval, aggregation, and analysis.

## Database Structure

The database contains five tables:

| Table | Description |
|---|---|
| `lab_technicians` | Technician information |
| `test_catalog` | Laboratory test details |
| `specimens` | Specimen collection information |
| `test_orders` | Laboratory test orders and their status |
| `test_results` | Completed test results |

The database uses primary keys, foreign keys, and relational constraints to maintain data integrity.

## Dataset Overview

The project uses **52 synthetic records** distributed across five tables.

| Table | Records |
|---|---:|
| `lab_technicians` | 10 |
| `test_catalog` | 10 |
| `specimens` | 10 |
| `test_orders` | 12 |
| `test_results` | 10 |
| **Total** | **52** |

No real patient data is used.

## SQL Analysis

Ten SQL queries were developed to demonstrate:

- SELECT statements and multi-table JOINs.
- COUNT and aggregate functions.
- GROUP BY and ORDER BY.
- Test frequency analysis.
- Technician workload analysis.
- Turnaround time calculations.
- Identification of tests exceeding expected turnaround times.
- Database modification using ALTER TABLE and UPDATE.

## Tableau Dashboard

An interactive Tableau Public dashboard was developed with four visualizations:

1. Test Volume by Category
2. Technician Workload
3. Average Turnaround by Test
4. Order Status Distribution

**Dashboard KPIs:**

| Metric | Result |
|---|---:|
| Total Orders | 12 |
| Completed Orders | 10 |
| Pending Orders | 1 |
| Cancelled Orders | 1 |
| Average Turnaround Time | 3.725 hours |

### View the Interactive Dashboard

[Open Clinical Laboratory Analytics Dashboard on Tableau Public](https://public.tableau.com/app/profile/nanda.shiny.binu/viz/ClinicalLaboratoryOperationsandTestTurnaroundAnalytics/ClinicalLaboratoryAnalyticsDashboard?publish=yes)

## Key Findings

- 10 of the 12 laboratory orders were completed.
- One order remained pending.
- One order was cancelled.
- The average turnaround time for completed orders was 3.725 hours.

These findings describe the synthetic project dataset and should not be interpreted as real-world laboratory performance.

## Project Limitations

- The dataset contains a relatively small number of synthetic records.
- The data does not represent actual laboratory operations or patient outcomes.
- A larger dataset would be needed to identify broader operational patterns.

## Future Improvements

- Expand the database with larger datasets.
- Incorporate additional laboratory performance indicators.
- Analyze turnaround trends over time.
- Explore automated data pipelines and real-time reporting.

## Author

**Nanda Shiny Binu**

Database Management and Data Analytics Project

