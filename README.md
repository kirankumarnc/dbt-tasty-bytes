# Tasty Bytes – dbt Analytics Engineering Project

## Project Overview

This project focuses on building an end-to-end analytics engineering solution using **dbt (Data Build Tool)** and **Snowflake**.

The Tasty Bytes sample dataset will be used to understand and implement dbt concepts, transform raw data into analytics-ready datasets, and develop reliable data models.

## Technology Stack

- **Data Warehouse:** Snowflake
- **Transformation:** dbt
- **Query Language:** SQL
- **Version Control:** Git & GitHub
- **Development Environment:** VS Code

## Project Architecture

The project follows a layered data transformation architecture:

```text
Source Data
    |
    v
Snowflake Database
    |
    v
Raw / Source Tables
    |
    v
Staging Models
    |
    v
Intermediate Models
    |
    v
Mart Models
    |
    v
Analytics-Ready Data
```

## dbt Concepts Covered

- dbt Project Setup
- Sources and Source Freshness
- Models and Materializations
- ref() and source()
- YAML Configuration
- Data Tests
- Jinja and Macros
- Seeds
- Snapshots
- Documentation

## Repository Structure

## Repository Structure

```text
dbt-tasty-bytes/
│
├── README.md
│
├── snowflake_setup/
│   ├── 01_database_and_schema.sql
│   ├── 02_file_format_and_stage.sql
│   ├── 03_create_warehouse.sql
│   ├── 04_create_raw_tables.sql
│   ├── 05_load_small_tables.sql
│   ├── 06_load_large_tables.sql
│   ├── 07_validate_and_cleanup.sql
│   └── 08_setup_dbt_role_and_environment.sql
│
├── tasty_bytes/
│   ├── dbt_project.yml
│   ├── models/
│   ├── macros/
│   ├── seeds/
│   ├── snapshots/
│   └── tests/
│
├── docs/
│
└── .gitignore
```


## Learning Objectives

1. Understand dbt architecture and workflow.
2. Build modular and reusable SQL transformations.
3. Implement data quality and testing practices.
4. Understand dependencies and model lineage.
5. Develop practical analytics engineering skills.

## Project Status

In Progress 
