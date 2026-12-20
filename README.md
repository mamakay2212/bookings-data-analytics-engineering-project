# Airbnb Analytics Engineering Project

## Project Overview

This project demonstrates the development of an end-to-end analytics engineering solution using dbt and Google BigQuery.

The objective is to transform raw Airbnb data into structured, reliable and analytics-ready datasets that support business reporting and decision-making.

The project follows a Medallion Architecture, consisting of Bronze, Silver and Gold layers.
```
bookings-data/
│
├── airbnb_dbt/
│   ├── analyses/
│   ├── macros/
│   ├── models/
│   │   ├── bronze/
│   │   ├── silver/
│   │   └── gold/
│   ├── snapshots/
│   ├── tests/
│   ├── dbt_project.yml
│   └── packages.yml
│
├── README.md
└── .gitignore
```

## Tech Stack

- **Google BigQuery:** Cloud data warehouse
- **dbt Core:** Data transformation and modelling
- **SQL:** Data extraction and transformation
- **Git & GitHub:** Version control

## Data Architecture

The project follows a three-layer data architecture:

### 1. Bronze Layer
- Loads raw Airbnb datasets into BigQuery.
- Maintains the initial structure of source data.
- Provides the foundation for downstream transformations.

### 2. Silver Layer
- Cleans and standardises raw datasets.
- Handles data quality issues.
- Applies transformations to prepare data for analytical use.

### 3. Gold Layer
- Combines transformed datasets into business-oriented models.
- Creates analytical tables for reporting and analysis using star schema.
- Includes a fact (table) model for consolidated Airbnb data and dimension tables for hosts, listings and bookings.

## Project Structure

```text
models/
├── bronze/
├── silver/
└── gold/
    └── obt.sql
    └── fact.sql

snapshots/
    └── dim_bookings.yml
    └── dim_listings.yml
    └── dim_hosts.yml

macros/
```

## Data Sources

The project uses Airbnb datasets covering:

- Bookings
- Hosts
- Listings

## Data Modelling

The project implements:
- Layered data transformations.
- dbt model dependencies using `ref()`.
- Source declarations using `source()`.
- Snapshotting to preserve historical changes in booking records.
- Data documentation and lineage.
- Data quality testing.

## Running the Project

Install dependencies:

```bash
dbt deps
```

Check the BigQuery connection:

```bash
dbt debug
```

Run transformations:

```bash
dbt run
```

Execute tests:

```bash
dbt test
```

Run snapshots:

```bash
dbt snapshot
```

Generate documentation:

```bash
dbt docs generate
```

Serve documentation locally:

```bash
dbt docs serve
```

## Future Improvements
- Implement additional data quality tests.
- Integrate automated CI/CD workflows.
- Build a Power BI dashboard for Airbnb performance analysis.
