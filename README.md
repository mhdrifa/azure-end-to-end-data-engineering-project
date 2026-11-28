# End-to-End Azure Data Engineering Project

## Project Overview

An end-to-end data engineering project
using Microsoft Azure services.

## Architecture

![Architecture](architecture/architecture.png)

## Technologies Used

- Azure Data Factory
- Azure Data Lake Storage Gen2
- Azure Databricks
- PySpark
- Delta Lake
- Azure Synapse Analytics
- Power BI
- Azure Key Vault

## Project Workflow

1. Data ingestion using Azure Data Factory.
2. Store raw data in Bronze layer.
3. Transform data using Databricks.
4. Store cleaned data in Silver layer.
5. Prepare Gold layer for analytics.
6. Query data using Synapse Analytics.
7. Build reports using Power BI.

## Medallion Architecture

- Bronze: Raw data
- Silver: Cleaned data
- Gold: Analytics-ready data

## Author

Muhammadhu Rifa
Computer Science Undergraduate
University of Ruhuna
