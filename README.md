# NYC Taxi Trip Analytics Pipeline
Showcase folder for project(s) completed via DE-Zoomcamp starting from October 2026. 

# Purpose
austin-cyr/de-zoomecamp is a Data Engineering Zoomcamp project designed to turn raw datasets into graphical charts in Looker through an end-to-end data pipeline. After spinning up the local environment in Docker, Kestra flows pull data from the DE Zoomcamp GitHub site into Google Cloud Storage buckets/BigQuery, where dbt transforms bucket data into raw tables and models it through staging into mart fact and dimension tables for BI visualization.

# Tech Stack

Languages & Notebooks: Python (.python-version, .py), Jupyter Notebooks (.ipynb), HCL (Terraform)
Package Management: uv (pyproject.toml, uv.lock)
Containerization: Docker (Dockerfile, docker-compose.yaml) and 
Orchestration: Kestra workflow flows (flows/*.yaml)
Infrastructure as Code: Terraform (terraform/main.tf)   
Warehouse: Google Cloud Storage/Big Query
Transformations: dbt
Visualization: Looker


#Architecture & Layout
Data Flow: Docker sets up the local environment → Kestra flows fetch data from the DE Zoomcamp GitHub site into Google Cloud / BigQuery buckets → dbt transforms bucket data into raw tables and moves it through staging layers into mart fact and dimension tables → Looker renders graphical charts from the modeled data.DE-zoomcamp/ — Primary workspace housing application code, container setups, and orchestration definitions:flows/ — YAML workflow definitions (04.yaml, 06.yaml–09.yaml, and 10_chat_without_rag.yaml) handling scheduled/orchestrated tasks and chat workflows.src/pipeline/ — Modular Python package structure for pipeline logic.Root scripts & notebooks (ingest_data.py, pipeline.py, upload_taxi_zone.py, notebook.ipynb, upload_data.ipynb) — Data extraction, transformation, and loading routines.Environment & docs (Dockerfile, docker-compose.yaml, pyproject.toml, uv.lock, resources.md, tf_setup.md) — Container definitions, locked Python dependencies, and setup references.terraform/ — Cloud infrastructure provisioning files (main.tf, .terraform.lock.hcl) used to provision cloud resources.   Key Entry PointsDE-zoomcamp/docker-compose.yaml — Launches the multi-container local development and orchestration stackDE-zoomcamp/flows/04.yaml through 10_chat_without_rag.yaml — Kestra workflow definitions for pulling and orchestrating pipeline stepsDE-zoomcamp/ingest_data.py — Standalone script for ingesting dataset recordsDE-zoomcamp/pipeline.py — Core pipeline execution scriptDE-zoomcamp/upload_taxi_zone.py — Utility script for loading taxi zone lookup dataterraform/main.tf — Entry point for provisioning cloud infrastructure   
