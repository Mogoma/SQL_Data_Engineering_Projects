# EDA w/ SQL: Job Market Analysis

![Overview](../images/1_1_Project1_EDA.png)

A SQL project on the data engineering job market using real world and real time data. It demonstrates my ability to **write production-quality analytical SQL queries, design efficient queries and turn business questions into data-driven insihts**.

## Executive Summary

- ✅ Project scope: Built 3 analytical queries that answer key questions about the data engineering job market.
- ✅ Data modelling: Used multi-table joins across fact and dimension tables toextract key insights.
- ✅ Analytics: Applied aggregations, filtering and sorting to find the top skills by demand, salary and overall value.
- ✅ Outcomes: Delivered actionable insights on SQL/Python dominance, Terraform value, undenieable cloud trends and salary patterns.

If you have a few minutes, review these:

1. [01_top_demanded_skills.sql](/1_EDA/01_top_demanded_skills.sql) - demand analysis with multi-table joins
2. [02_top_paying_skills.sql](/1_EDA/02_top_paying_skills.sql) - salary analysis with aggregation
3. [03_optimal_skills.sql](/1_EDA/03_optimal_skills.sql) - combined demand and salary optimization query

## Problem and Context

A job market analyst needs to answer these questions:

- 💥**Most in-demand** - _which skills are most in-demand for data engineers_
- 💲 **Highest paid** - _which skills command the highest salaries_
- 🎯 **Best trade-off** - _which is the optimal skill set balancing demand and compensation_

This project analyzes a data warehouse built using a star schema design. The warehouse structure consists of:  
![Data Warehouse Schema](../images/1_2_Data_Warehouse.png)

- **Fact Table**: `job_postings_fact` - Central table containing job posting details(job titles, locations, salaries, dates etc.)
- **Dimension Tables**:
  - `company_dim` - company information linked to job postings
  - `skills_dim` - skills catalog with skill names and types
- **Bridge Table**: `skills_job_dim` - Resolves the many-to-many relationship between job postings and optimal skill combinations for data engineering roles.

## Tech Stack

- 🔩 **Query Engine**: DuckDB for fast OLAP-style analytical queries
- 🧾 **Language**: SQL(ANSI-style with analytical functions)
- 📊 **Data Model**: Star schema with fact + dimension + bridge tables
- 🛠 **Development**: VS Code for SQL editing + Terminal for DuckDB CLI
- 📦 **Version Control**: Git/GitHub for versioned SQL scripts

## Analysis Overview

### Query Structure

1. [01_top_demanded_skills.sql](/1_EDA/01_top_demanded_skills.sql) - Identifying the 10 most in-demand skills for remote data engineers
2. [02_top_paying_skills.sql](/1_EDA/02_top_paying_skills.sql) - Using salary and demand metrics to analyze the top 25 highest paying skills in data engineering
3. [03_optimal_skills.sql](/1_EDA/03_optimal_skills.sql) - Calculates an optimal score using natural log of demand combined with median salary to identify the most valuable skills to learn

### Key Insights

- 🧠 Core languages: SQL and Python each appear in ~29,000 job postings, making them the most demanded skills
- ☁ Cloud platforms: AWS and Azure are critical for modern data engineering roles
- 🧱 Infra & tooling: Kubernetes, Docker, and Terraform are associated with premium salaries
- 🔥 Big data tools: Apache Spark shows strong demand with competitive compensation

## SQL Skills Demonstrated

### Query Design & Optimization

- \*\*Complex joins: Multi-table INNER JOIN operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
- **Aggregations**: COUNT(), MEDIAN(), ROUND() for statistical analysis
- **Filtering**: Boolean logic with WHERE clauses and multiple conditions (job_title_short, job_work_from_home, salary_year_avg IS NOT NULL)
- **Sorting & Limiting**: ORDER BY with DESC and LIMIT for top-N analysis

### Data Analysis Techniques

- **Grouping**: GROUP BY for categorical analysis by skill
- **Mathematical Functions**: LN() for natural logarithm transformation to normalize demand metrics
- **Calculated Metrics**: Derived optimal score combining log-transformed demand with median salary
- **HAVING Clause**: Filtering aggregated results(skills with >= 100 postings)
- **NULL Handling**: Proper filtering of incomplete records(salary_year_avg IS NOT NULL)
