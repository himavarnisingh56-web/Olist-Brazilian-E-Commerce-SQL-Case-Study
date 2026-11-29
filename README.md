# Olist Brazilian E-Commerce SQL Case Study

An end-to-end SQL analytics project exploring the Olist Brazilian E-Commerce Public Dataset. The project uses Databricks SQL to investigate sales performance, product categories, delivery experience, payments, seller performance, repeat purchases, and customer retention.

## Project Overview

The goal of this case study is to answer 10 business questions using SQL, document the analytical approach, and translate query results into business insights.

- **Dataset:** Olist Brazilian E-Commerce Public Dataset (Kaggle)
- **SQL environment:** Databricks SQL
- **Repository:** GitHub
- **Databricks notebook:** [Open the complete SQL analysis notebook](notebooks/olist_sql_case_study.ipynb)
- **Analysis scope:** Orders, customers, order items, payments, products, reviews, and sellers

## Business Questions

| # | Business question | Analysis |
|---|---|---|
| BQ1 | How does revenue trend over time? | Monthly revenue and average order value |
| BQ2 | Which product categories generate the most revenue? | Revenue by product category |
| BQ3 | How is revenue and order volume distributed across customer states? | State-level revenue and order share |
| BQ4 | Which states experience the highest late-delivery rates? | Late-delivery analysis |
| BQ5 | How does delivery delay relate to customer review scores? | Delivery delay versus review scores |
| BQ6 | What payment methods do customers use, and how are installments distributed? | Payment types and installment analysis |
| BQ7 | How does revenue change month over month? | Monthly revenue, revenue difference, and MoM growth |
| BQ8 | What percentage of customers make repeat purchases? | One-time versus repeat customers |
| BQ9 | Who are the top three sellers by revenue in each state? | State-level seller ranking |
| BQ10 | How well does the business retain customers after their first purchase? | Monthly customer cohort retention |

## Key Findings

The following findings are based on the queries executed and results recorded during the project:

- **Repeat purchasing:** 2,801 of 93,358 unique customers made more than one delivered purchase, resulting in a repeat purchase rate of **3.00%**.
- **Month 1 retention:** In the October 2017 cohort, 31 of 4,328 customers returned in the following calendar month (**0.72%**).
- **Month 1 retention:** In the November 2017 cohort, 40 of 7,060 customers returned in the following calendar month (**0.57%**).
- **Retention opportunity:** The displayed larger cohorts have Month 1 retention below 1%, indicating an opportunity to investigate customer engagement and repeat-purchase strategies.

## Repository Structure

```text
Olist-sql-case-study/
├── notebooks/
│   └── olist_sql_case_study.ipynb
├── queries/
│   ├── 00_data_checks.sql
│   ├── 01_monthly_revenue.sql
│   ├── 02_top_10_categories.sql
│   ├── 03_revenue_order_share_by_state.sql
│   ├── 04_late_delivery_analysis.sql
│   ├── 05_delivery_delay_vs_review_scores.sql
│   ├── 06_payment_methods_installments.sql
│   ├── 07_month_over_month_revenue_growth.sql
│   ├── 08_repeat_purchase_rate.sql
│   ├── 09_top_3_sellers_by_state.sql
│   ├── 10_customer_cohort_retention.sql
│   └── 10_month_one_retention_validation.sql
├── screenshots/
│   ├── bq1_monthly_revenue.png
│   ├── bq2_top_categories.png
│   ├── bq5_delivery_vs_reviews.png
│   ├── bq8_repeat_purchase_rate.png
│   ├── bq10_cohort_retention.png
│   └── bq10_month_one_validation.png
└── notes/
    ├── data_exploration.md
    └── business_insights.md
```

## Data Preparation and Analysis Decisions

Before answering the business questions, the dataset was explored and checked for data quality.

- Revenue and delivery analyses use delivered orders unless a question requires a different population.
- Customer repeat-purchase and retention analyses use `customer_unique_id`, which represents the customer across orders.
- Product revenue is calculated using `order_items.price`. Payment values can include freight and should not be treated as interchangeable with item revenue.
- Delivery-time analysis excludes records with missing delivery dates.
- Joins between order items and payments require care because an order can contain multiple items and multiple payment records. Payment data should be aggregated to order level before joining when both are needed.
- Monthly data includes sparse periods at the beginning and end of the dataset; interpret those months with the dataset's date coverage in mind.

More detail is available in [Data Exploration Notes](notes/data_exploration.md).

## SQL Skills Demonstrated

- Common Table Expressions (CTEs)
- INNER JOIN and LEFT JOIN
- GROUP BY and aggregate functions
- CASE WHEN
- COUNT(DISTINCT)
- Date and time functions, including `DATE_TRUNC`, `DATEDIFF`, `MONTHS_BETWEEN`, and `ADD_MONTHS`
- Window functions, including `LAG` and `RANK`
- Ranking with `PARTITION BY`
- Conditional calculations and percentage metrics
- Cohort analysis and retention calculations
- Data quality checks and join-cardinality validation

## How to Use This Repository

1. Review the data exploration notes to understand the dataset and analytical decisions.
2. Open the [Databricks notebook](notebooks/olist_sql_case_study.ipynb) for the complete analysis with SQL and Markdown explanations.
3. Alternatively, open the standalone SQL files in the `queries/` folder.
4. Run the queries in a Databricks environment where the Olist tables are available under the `workspace.olist` schema.
5. Review the comments in each query for its business question, approach, and SQL concepts.

> Note: The SQL scripts use the Databricks table prefix `workspace.olist`. If your catalog or schema is different, update the table references to match your environment.

## Dataset

The project uses the **Olist Brazilian E-Commerce Public Dataset**, made available on Kaggle. The dataset contains information about orders, customers, sellers, products, payments, reviews, and delivery.

## Author

Created as a portfolio project to demonstrate practical SQL, data analysis, data quality validation, and business insight development.


## Query Result Screenshots

Selected Databricks SQL outputs from the analysis are included below.

### BQ1 — Monthly Revenue

![Monthly revenue results](screenshots/bq1_monthly_revenue.png)

### BQ2 — Top 10 Product Categories

![Top product categories](screenshots/bq2_top_categories.png)

### BQ5 — Delivery Delay vs. Review Scores

![Delivery delay versus review scores](screenshots/bq5_delivery_vs_reviews.png)

### BQ8 — Repeat Purchase Rate

![Repeat purchase rate](screenshots/bq8_repeat_purchase_rate.png)

### BQ10.1 — Customer Cohort Retention

![Customer cohort retention](screenshots/bq10_cohort_retention.png)

### BQ10.2 — Month 1 Retention Validation

![Month one retention validation](screenshots/bq10_month_one_validation.png)
