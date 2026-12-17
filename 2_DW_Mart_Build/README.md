# 🏗 Data Warehouse & Mart Build: Production ETL Pipeline
End to end data engineering piepline that transfroms csv files from Google Cloud Storage into a normalized star schema data Warehouse and then builds different analytical marts for different use cases.

![Data Pipeline](/images/1_2_Project2_Data_Pipeline.png)

##  📃 Executive Summary
- ✅ **Pipeline Scope:** Built a complete **ETL Pipeline** from raw CSVs to a start schema warehouse and finally analytical marts.
- ✅ **Data Modelling:** Designed a **star schema** with fact tables, dimensions and bridge tables for many-to-many relationships.
- ✅ **ETL Development:** Implemented **extract**, **transform**, **load** processes with idempotent operations and quality checks.
- ✅ **Mart Architecture:** Created specialized **data marts** (flat, skills, priority) with additive measures and incremental update patterns.



## 🔒 Problem and Context
CSV files containing raw job postings in Google Cloud Storage are flat and not structured for analytical queries. Analysts need to answer:

- Which skills are most in-demand over time?
- What are hiring trends by company and location?
- How do salary patterns vary by role and skill?

**Challenge:** Data teams(Analysts, Scientists) need a single source of truth system—a data warehouse—to enable consistent, reliable analysis across the organization. Additionally, specialized data marts are required to optimize resources by pre-aggregating data for specific business use cases, reducing query complexity and improving performance for common analytical patterns.

**Solution:** End-to-end ETL pipeline that extracts CSVs from cloud storage, normalizes them into a star schema warehouse (separating facts from dimensions), and creates specialized data marts optimized for specific use cases (flat queries, skill demand analysis, priority role tracking).





## 🧰 Tech Stack
- 🐤 Database: DuckDB (file-based OLAP database with GCS integration via httpfs)
- 🧮 Language: SQL (DDL for schema design, DML for data loading and transformation)
- 📊 Data Model: Star schema (fact + dimension + bridge tables)
- 🛠️ Development: VS Code for SQL editing + Terminal for DuckDB CLI execution
- 🔧 Automation: Master SQL script for pipeline orchestration
- 📦 Version Control: Git/GitHub for versioned pipeline scripts
- ☁️ Storage: Google Cloud Storage for source CSV files



## Pipeline Architecture
![Data Pipeline](/images/1_2_Project2_Data_Pipeline.png)

The pipeline transforms job posting CSVs from Google Cloud Storage into a normalized star schema data warehouse, then builds specialized analytical data marts. BI tools (Excel, Power BI, Tableau, Python) consume from both the warehouse and marts.

### Data Warehouse
![Data Warehouse architecture](/images/1_2_Data_Warehouse%20(1).png)

- **SQL Files:**
    - ['01_create_tables_dw.sql'](./01_create_tables_dw.sql01_create_tables_dw.sql) - Defines star schema with 4 core tables.
    - ['02_load_schema_dw.sql'](./02_load_schema_dw.sql) - Extracts CSVs from Google Cloud Storage and loads into warehouse tables

- **Purpose:** Star schema serving as single source of truth for analytical queries.
- **Grain:** One row per job posting in the fact table (job_postings_fact).

### Flat Mart
Denormalized table with all dimensions for ad-hoc queries
![Flat Mart architecture](/images/1_2_Flat_Mart.png)

- **SQL File:** ['03_create_flat_mart.sql'](./03_create_flat_mart.sql) – Builds denormalized table with all dimensions joined.
- **Purpose:** Denormalized table for quick ad hoc queries.
- **Grain:** One row per job posting with all dimensions joined.

### Skills Mart
Time series skill demand analysis with additive measures.
![Skills Mart architecture](/images/1_2_Skills_Mart.png)

- **SQL File:** ['04_create_skills_mart.sql'](./04_create_skills_mart.sql) – Builds time-series skill demand mart
- **Purpose:** Time-series analysis of skill demand over time with additive measures
- **Grain:** skill_id + month_start_date + job_title_short
- **Key Features:** All measures are additive (counts/sums) for safe re-aggregation

### Priority Mart
Priority role tracking with incremental updates using MERGE operations.
![Priority Mart architecture](/images/1_2_Priority_Mart.png)

- **SQL File:** 
    - ['05_create_priority_mart.sql'](./05_create_priority_mart.sql) – Builds priority role and jobs snapshot
    - ['06_update_priority_mart.sql'](./06_update_priority_mart.sql) - Incremental update using MERGE (upsert pattern)
- **Purpose:** Tracks priority roles with incremental updates for efficiency
- **Grain:** job_posting_id + month_start_date - One row per job posting with priority level assignment.
- **Key Features:** MERGE operations for incremental updates - demonstrates production-ready upsert patterns (INSERT, UPDATE, DELETE in single statement)



## 💻 Data Engineering Skills Demonstrated

### ETL Pipeline Development
 - **Extract:** Direct CSV loading from Google Cloud Storage using DuckDB's httpfs extension
- **Transform:** Data normalization, type conversion (CAST, DATE_TRUNC), and quality filtering
- **Load:** Idempotent table creation with DROP TABLE IF EXISTS patterns
- **Incremental Updates:** MERGE operations for upsert patterns (INSERT, UPDATE, DELETE in single statement)
- **Orchestration:** Master SQL script (build_marts.sql) for automated pipeline execution
### Dimensional Modeling
- **Star Schema Design:** Fact table (job_postings_fact) with dimension tables (company_dim, skills_dim)
- **Bridge Tables:** Many-to-many relationship handling (skills_job_dim, bridge_company_location, bridge_job_title)
- **Grain Definition:** Proper fact table granularity (skill+month, company+title+location+month)
- **Additive Measures:** Counts and sums that can be safely re-aggregated at any level

### SQL Advanced Techniques
- **DDL Operations:** CREATE TABLE, DROP TABLE, CREATE SCHEMA for schema management
- **DML Operations:** INSERT INTO ... SELECT with explicit column mapping from CSV sources
- **MERGE Operations:** Incremental updates using MERGE INTO with WHEN MATCHED, WHEN NOT MATCHED, and WHEN NOT MATCHED BY SOURCE clauses for production-ready upsert patterns
- **CTEs:** Common Table Expressions for complex transformations and boolean flag conversions
- **Date Functions:** DATE_TRUNC('month'), EXTRACT(quarter) for temporal dimension creation
- **String Functions:** STRING_AGG for concatenation, REPLACE for data cleaning
- **Boolean Logic:** CASE WHEN conversions for aggregating flags (remote, health insurance, no degree)
### Data Quality & Production Practices
- **Idempotency:** All scripts safely rerunnable without side effects
- **Data Validation:** Verification queries at each pipeline step to ensure data integrity
- **Type Safety:** Proper data type definitions (VARCHAR, INTEGER, DOUBLE, BOOLEAN, TIMESTAMP)
- **Schema Organization:** Separate schemas (flat_mart, skills_mart, priority_mart, company_mart) for logical separation
- **Error Handling:** Structured script execution with clear error messages and progress reporting

