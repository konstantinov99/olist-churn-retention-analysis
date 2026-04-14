\# Churn Analysis and Retention Strategy (Olist E-commerce)



\## Overview

This project analyzes customer churn in an e-commerce marketplace using transactional data.



Goal:

\- identify key drivers of churn

\- propose actionable retention strategies



The project covers the full analytics pipeline:

\- SQL data preparation

\- churn definition

\- feature engineering

\- analysis in pandas

\- business recommendations



\---



\## Business Problem

Many customers make only one purchase and never return.



This creates:

\- high customer acquisition costs

\- low lifetime value



The main questions:

1\. Why do customers churn?

2\. How can we reduce churn?



\---



\## Dataset

Olist Brazilian E-Commerce Dataset



Contains:

\- orders

\- customers

\- payments

\- order items

\- reviews



\~90k customers after processing



\---



\## Tech Stack

\- PostgreSQL

\- DBeaver

\- Python

\- pandas

\- matplotlib

\- Jupyter Notebook



\---



\## Data Pipeline (SQL)



1\. Raw data loaded into PostgreSQL (`raw` schema)



2\. Base table created by joining:

&#x20;  - orders

&#x20;  - customers

&#x20;  - payments

&#x20;  - items

&#x20;  - reviews



3\. Churn definition:

&#x20;  - customer churn = no repeat purchase within 90 days

&#x20;  - last-period customers excluded (right censoring)



4\. Customer mart created with features:

&#x20;  - orders\_cnt

&#x20;  - revenue

&#x20;  - avg\_check

&#x20;  - avg\_items

&#x20;  - avg\_review

&#x20;  - avg\_delivery\_days

&#x20;  - churn



\---



\## Analysis Approach



Performed in pandas:



\- churn rate calculation

\- comparison of churn vs non-churn

\- segmentation using bins:

&#x20; - orders count

&#x20; - revenue

&#x20; - average check

&#x20; - delivery time

&#x20; - review score



\---



\## Key Findings



\### 1. Purchase frequency is the main driver

Customers with only 1 order have nearly 100% churn.



Customers with more orders churn significantly less.



\---



\### 2. Revenue and average check have weak impact

Higher spending slightly reduces churn, but effect is small.



\---



\### 3. Delivery time is not a strong driver

No significant relationship between delivery time and churn.



\---



\### 4. Review score is not a strong driver

Higher reviews do not correlate with lower churn.



\---



\## Business Interpretation



The main problem is not poor service quality.



The main problem is:

\- customers make 1 purchase

\- they do not return



This is a \*\*low repeat purchase problem\*\*.



\---



\## Retention Strategy



\### 1. Focus on second purchase

Main goal:

\- convert 1st purchase → 2nd purchase



Actions:

\- discount on next order

\- free shipping for repeat purchase

\- reminder emails after purchase



\---



\### 2. Customer segmentation



\- 1 order → aggressive retention

\- 2+ orders → loyalty programs



\---



\### 3. Re-engagement



\- email campaigns

\- push notifications

\- personalized recommendations



\---



\### 4. UX improvements



\- simplify repeat purchase

\- show recommendations after checkout



\---



\## Project Structure



churn-project/

├── data/

│ └── customers.csv

├── notebooks/

│ └── 01\_churn\_analysis.ipynb

├── sql/

│ ├── 01\_create\_tables.sql

│ ├── 02\_base.sql

│ ├── 03\_churn.sql

│ ├── 04\_customers.sql

│ └── 05\_checks.sql

└── README.md



\---



\## How to Reproduce



1\. Load raw data into PostgreSQL



2\. Run SQL scripts:

&#x20;  - 01\_create\_tables.sql

&#x20;  - 02\_base.sql

&#x20;  - 03\_churn.sql

&#x20;  - 04\_customers.sql



3\. Export:

```sql

SELECT \* FROM mart.customers;



4. Save as: data/customers.csv



5\. Run notebook: notebooks/01\_churn\_analysis.ipynb



Limitations

&#x20;-churn defined analytically (not real CRM churn)

&#x20;-limited features

&#x20;-missing reviews

&#x20;-aggregated data



Next Steps

&#x20;-cohort analysis

&#x20;-retention curves

&#x20;-more behavioral features

&#x20;-dashboard (Power BI)



Author



Yevhen Konstantinov  

Data Analyst (Junior)  

GitHub: https://github.com/konstantinov99

Email: genyakon9999@gmail.com



Data Analyst portfolio project



\---

