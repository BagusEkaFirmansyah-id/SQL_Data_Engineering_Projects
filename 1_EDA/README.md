# 📊 Data Engineer Job Market Analysis with SQL

> 🇮🇩 Versi Bahasa Indonesia: [README_id.md](./README_id.md)

![Project banner](../image/1_1_Project1_EDA.png)

![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![DuckDB](https://img.shields.io/badge/DuckDB-OLAP-yellow)
![Schema](https://img.shields.io/badge/Data%20Model-Star%20Schema-green)

An exploratory data analysis project in SQL that answers one question: **which skills should an aspiring data engineer learn first?** Using synthetic job posting data, I write analytical queries that turn raw postings into clear, data-driven answers.

## 📑 Table of Contents

- [Executive Summary](#-executive-summary)
- [Business Questions](#-business-questions)
- [Data Model](#-data-model)
- [Tech Stack](#-tech-stack)
- [The Three Queries](#-the-three-queries)
- [Key Insights](#-key-insights)
- [SQL Skills Demonstrated](#-sql-skills-demonstrated)

## 🧾 Executive Summary

| | |
|---|---|
| **Scope** | 3 analytical queries on the data engineer job market |
| **Data modeling** | Multi-table joins across fact, dimension, and bridge tables |
| **Techniques** | Aggregations, filtering, sorting, and a custom scoring metric |
| **Outcome** | Actionable insights on skill demand, salary, and the best value to learn |

⏱️ **Short on time? Start with these:**

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql) – demand analysis with multi-table joins
2. [`02_top_paying_skills.sql`](./02_top_paying_skills.sql) – salary analysis with aggregations
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql) – demand and salary combined into one score

## 🎯 Business Questions

| # | Question | Focus |
|---|----------|-------|
| 1 | Which skills are most in demand for data engineers? | 🎯 Demand |
| 2 | Which skills command the highest salaries? | 💰 Pay |
| 3 | Which skills offer the best balance of demand and pay? | ⚖️ Trade-off |

## 🗂️ Data Model

The analysis runs on a **data warehouse with a star schema**:

![Data warehouse schema](../image/1_2_Data_Warehouse.png)

| Table | Type | Role |
|-------|------|------|
| `job_postings_fact` | Fact | Central table: job titles, locations, salaries, dates, etc. |
| `company_dim` | Dimension | Company information linked to each posting |
| `skills_dim` | Dimension | Skills catalog (skill name and type) |
| `skills_job_dim` | Bridge | Resolves the many-to-many link between postings and skills |

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| 🐤 **DuckDB** | Fast OLAP-style analytical queries |
| 🧮 **SQL** | ANSI-style SQL with analytical functions |
| 📊 **Star schema** | Fact + dimension + bridge tables |
| 🛠️ **VS Code + Terminal** | SQL editing and DuckDB CLI |
| 📦 **Git/GitHub** | Version control for SQL scripts |

## 🔍 The Three Queries

### 1️⃣ Top Demanded Skills
[`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql)
Finds the **10 most in-demand skills** for remote data engineer positions.

### 2️⃣ Top Paying Skills
[`02_top_paying_skills.sql`](./02_top_paying_skills.sql)
Analyzes the **25 highest-paying skills**, with salary and demand metrics side by side.

### 3️⃣ Optimal Skills
[`03_optimal_skills.sql`](./03_optimal_skills.sql)
Calculates an **optimal score** that combines the **natural log of demand** with **median salary**, so you can see which skills are most worth learning. The log keeps very high-demand skills from drowning out everything else.

## 💡 Key Insights

- 🧠 **Core languages:** SQL and Python each appear in ~29,000 job postings, making them the most demanded skills.
- ☁️ **Cloud platforms:** AWS and Azure are critical for modern data engineering roles.
- 🧱 **Infrastructure and tooling:** Kubernetes, Docker, and Terraform are associated with premium salaries.
- 🔥 **Big data tools:** Apache Spark shows strong demand with competitive compensation.

## 🧰 SQL Skills Demonstrated

### Query Design and Optimization

| Skill | Examples from this project |
|-------|----------------------------|
| **Complex joins** | Multi-table `INNER JOIN` across `job_postings_fact`, `skills_job_dim`, and `skills_dim` |
| **Aggregations** | `COUNT()`, `MEDIAN()`, `ROUND()` for statistical analysis |
| **Filtering** | `WHERE` with multiple conditions (`job_title_short`, `job_work_from_home`, `salary_year_avg IS NOT NULL`) |
| **Sorting and limiting** | `ORDER BY ... DESC` and `LIMIT` for top-N analysis |

### Data Analysis Techniques

| Technique | Examples from this project |
|-----------|----------------------------|
| **Grouping** | `GROUP BY` for analysis by skill |
| **Math functions** | `LN()` to normalize demand |
| **Calculated metrics** | Optimal score = log-transformed demand combined with median salary |
| **HAVING clause** | Keep only skills with at least 100 postings |
| **NULL handling** | Exclude incomplete records (`salary_year_avg IS NOT NULL`) |

---

⭐ If you find this project useful, feel free to star the repo!
