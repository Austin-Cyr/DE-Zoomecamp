# NYC Taxi Trip Analytics Pipeline
Showcase folder for project(s) completed via DE-Zoomcamp starting from October 2026 to December 2026.

## Overview
An end-to-end batch data engineering pipeline that ingests raw data from https://github.com/DataTalksClub/nyc-tlc-data, provisions cloud infrastructure via **Terraform**, orchestrates ingestion into a cloud data lake and warehouse using **Kestra**, transforms data across `raw`, `staging`, and `mart` layers with **dbt**, and visualizes business metrics in **Looker Studio**.

### Problem Statement
City planners lacked a single source of truth location to review historical taxi trips handled by the yellow and green taxis within the NYC limits across boroughs. The planners had access to monthly CSV files for each the yellow and green taxis, and wished for them to be sourced in one location, automatically uploaded and refreshed to a graphical chart to review trends across fares, boroughs and volume. 

## Tech Stack
* **Containerization:** Docker & Docker Compose
* **Infrastructure as Code (IaC):** Terraform
* **Orchestration:** Kestra
* **Cloud Storage & Data Warehouse:** Google Cloud Storage (GCS) & BigQuery *(or AWS S3 / Snowflake)*
* **Data Transformation:** dbt (Data Build Tool)
* **BI & Visualization:** Looker Studio

## Architecture & Data Flow
1. **Local Environment (Docker):** Containerizes Kestra, PostgreSQL (Kestra metadata backend), and local CLI tooling (Terraform + dbt) for reproducible execution.
2. **Infrastructure Provisioning (Terraform):** Declaratively creates the cloud storage bucket (data lake) and data warehouse datasets (`raw`, `staging`, `marts`).
3. **Ingestion & Orchestration (Kestra):** Scheduled/backfilled workflows extract data from [Source API / CSV URL], upload raw files to the GCS bucket, and load them into the `raw` warehouse dataset.
4. **Transformation (dbt):** Models clean, deduplicate, and join data through three layers:
   * `raw`: External or append-only tables mirroring source files.
   * `staging`: Cleaned data types, standardized column names, and basic filtering.
   * `marts`: Star-schema fact and dimension tables (`fct_trips`, `dim_zones`) optimized for BI queries.
5. **Visualization (Looker Studio):** Connects directly to the `marts` dataset to power an interactive dashboard.

## Project Structure
```text
├── docker/
│   ├── Dockerfile              # Custom environment with Python, dbt, and Terraform CLIs
│   └── docker-compose.yml      # Spins up Kestra, Postgres, and dev runner container
├── terraform/
│   ├── main.tf                 # Cloud bucket and data warehouse dataset definitions
│   ├── keys           # Project ID, region, and resource naming variables
├── kestra/
│   |── 06_GCP_kv.yaml          # Explanatory flow
│   |── 07_GCP_setup.yaml         # Setup flow: Setup GCP bucket and dataset
│   |── 08_GCP_taxi.yaml          # Batch flow: Extract -> Cloud Bucket -> Raw Table
│   |── 09_GCP_taxi_schedule.yaml # Scheduled flow: Extract -> Cloud Bucket -> Raw Table
├── dbt/
│   ├── dbt_project.yml         # dbt project configuration and materialization rules
│   ├── packages.yml            # dbt_utils dependencies
|   └── macros/
│       ├── get_payment_type_description.sql # convert payment type descriptions from integers to descriptions
│   └── models/
│       ├── core/
│       │   ├── dim_zones.sql        # Dimension table of taxi zone references
│       │   └── fact_trips.sql       # Combine Green and Yellow datasets
│       └── staging/
│           ├── schema.yml                  # Primary key and relationship tests
│           ├── stg_green_trip_data.sql     # Script raw data into staging view, creating unique trip id, including macros
│           └── stg_yellow_trip_data.sql    # Script raw data into staging view, creating unique trip id, including macros
|   └── seeds/
│       ├── taxi_lookup_zone.csv             # source file for dim_zones
├── docs/
│   ├── architecture.png        # System architecture diagram
│   └── dashboard.png           # Screenshot of Looker Studio report
├── .env.example                # Template for cloud credentials and project variables
├── .gitignore
└── README.md
```
