# Hospital Billing Analytics Platform: Medallion Architecture on Databricks

A Lakeflow Spark Declarative Pipelines project (SQL) that turns a messy hospital billing CSV into
trusted Gold tables, then shows the results in a Power BI dashboard.

**Business problem:** A hospital chain exports its billing data to a CSV file, and managers want to know how much
revenue each department, branch and insurance payer brings in. The file has duplicate rows, extra spaces, mixed
capitals, blank values and impossible quantities and prices, and reports were made by hand in Excel every month.
This pipeline cleans the data automatically and can be re-run with one click.

## Architecture

![End-to-end data flow](images/architecture.png)


Source CSV -> Bronze -> Silver (clean + rejected) -> Gold (5 tables) -> Power BI dashboard

## Tools
Databricks, Unity Catalog Volume, Lakeflow Spark Declarative Pipelines, SQL, Power BI

## Dataset
Synthetic file `hospital_billing_raw.csv`: 1,010 rows, 20 columns, 330 patient visits in 2025.
It contains no real patient data.

## Project structure
- `data/`: the raw CSV
- `pipeline/`: the 4 SQL files (Bronze, Silver, Gold, Data Quality)
- `docs/`: cleaning rules
- `images/`: architecture diagram
- `dashboard/`: Power BI dashboard file
- `screenshots/`: pipeline graph, data quality result, Gold tables, dashboard pages

## How to run
1. In Databricks, create the catalog `healthcare_catalog`, schema `billing` and volume `raw_files`.
2. Upload `data/hospital_billing_raw.csv` into the volume.
3. Create an ETL pipeline, set the default catalog to `healthcare_catalog` and the schema to `billing`.
4. Add the 4 SQL files from `pipeline/` and click Run pipeline.
5. Open `gold_data_quality` and check that bronze rows = clean rows + rejected rows + duplicate rows.
6. Build the Power BI dashboard on the Gold tables (Get Data -> Azure Databricks, then import the five `gold_*` tables).

## Results
| Metric | Value |
|---|---|
| Bronze rows | 1,010 |
| Clean rows | 968 |
| Rejected rows | 22 |
| Duplicates removed | 20 |
| Reconciliation | Passed |
| Total revenue | ₹30.17 lakh |
| Patient visits | 330 |

## Cleaning rules
See [docs/cleaning_rules.md](docs/cleaning_rules.md)

## Screenshots

### Pipeline graph
![Pipeline graph](screenshots/pipeline_graph.png)

### Data quality result
![Data quality](screenshots/data_quality_result.png)

### Gold tables
![Gold tables](screenshots/gold_tables.png)

### Dashboard: Overview
![Overview](screenshots/dashboard_overview.png)

### Dashboard: Branch and Payer
![Branch and Payer](screenshots/dashboard_branch_payer.png)

### Dashboard: Data Quality
![Dashboard data quality](screenshots/dashboard_data_quality.png)
