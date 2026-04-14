# Churn Analysis and Retention Strategy (Olist E-commerce)

## Overview
This project analyzes customer churn in an e-commerce marketplace using transactional data.

Goal:
- identify key drivers of churn
- propose actionable retention strategies

The project covers the full analytics pipeline:
- SQL data preparation
- churn definition
- feature engineering
- analysis in pandas
- business recommendations

---

## Business Problem
Many customers make only one purchase and never return.

This creates:
- high customer acquisition costs
- low lifetime value

The main questions:
1. Why do customers churn?
2. How can we reduce churn?

---

## Dataset
Olist Brazilian E-Commerce Dataset

Contains:
- orders
- customers
- payments
- order items
- reviews

~90k customers after processing

---

## Tech Stack
- PostgreSQL
- DBeaver
- Python
- pandas
- matplotlib
- Jupyter Notebook

---

## Data Pipeline (SQL)
1. Raw data loaded into PostgreSQL ('raw' schema)
2. Base table created by joining:
- orders
- customers
- payments
- items
- reviews
3. Churn definition:
- customer churn = no repeat purchase within 90 days
- last-period customers excluded (right censoring)
4. Customer mart created with features:
- orders_cnt
- revenue
- avg_check
- avg_items
- avg_review
- avg_delivery_days
- churn

---

## Analysis Approach

Performed in pandas:
- churn rate calculation
- comparison of churn vs non-churn
- segmentation using bins:
  - orders count
  - revenue
  - average check
  - delivery time
  - review score

---

## Key Findings

### 1. Purchase frequency is the main driver
Customers with only 1 order have nearly 100% churn.

Customers with more orders churn significantly less.

---

### 2. Revenue and average check have weak impact
Higher spending slightly reduces churn, but effect is small.

---

### 3. Delivery time is not a strong driver
No significant relationship between delivery time and churn.

---

### 4. Review score is not a strong driver
Higher reviews do not correlate with lower churn.

---

## Business Interpretation

The main problem is not poor service quality.

The main problem is:
- customers make 1 purchase
- they do not return

This is a **low repeat purchase problem**.

---

## Retention Strategy

### 1. Focus on second purchase
Main goal:
- convert 1st purchase → 2nd purchase

Actions:
- discount on next order
- free shipping for repeat purchase
- reminder emails after purchase

---

### 2. Customer segmentation

- 1 order → aggressive retention
- 2+ orders → loyalty programs

---

### 3. Re-engagement

- email campaigns
- push notifications
- personalized recommendations

---

### 4. UX improvements

- simplify repeat purchase
- show recommendations after checkout

---

## Project Structure

churn-project/
    data/
        customers.csv
    notebooks/
        01_churn_analysis.ipynb
    sql/
        01_create_tables.sql
        02_base.sql
        03_churn.sql
        04_customers.sql
        05_checks.sql
    README.md

---

## How to Reproduce

1. Load raw data into PostgreSQL

2. Run SQL scripts:
- 01_create_tables.sql
- 02_base.sql
- 03_churn.sql
- 04_customers.sql

3. Export:
sql
SELECT \* FROM mart.customers;

4. Save as:
data/customers.csv

5. Run notebook:
notebooks/01_churn_analysis.ipynb

Limitations
-churn defined analytically (not real CRM churn)
-limited features
-missing reviews
-aggregated data

Next Steps
-cohort analysis
-retention curves
-more behavioral features
-dashboard (Power BI)

Author
Yevhen Konstantinov  
Data Analyst (Junior)  
GitHub: https://github.com/konstantinov99
Email: genyakon9999@gmail.com

Data Analyst portfolio project

---
