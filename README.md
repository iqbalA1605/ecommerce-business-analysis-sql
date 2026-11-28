# E-Commerce Business Data Analysis Using SQL
**Module 03 – Week 3 | Data Science Virtual Internship**

## Project overview
Analyze the UCI Online Retail transactions with MySQL 8.0. The project covers database/table creation, CSV import, cleaning, SELECT, WHERE, ORDER BY, GROUP BY, aggregate functions, JOINs and business insights.

## Dataset
Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33  
Dataset: https://archive.ics.uci.edu/dataset/352/online-retail  
The data describes a UK-based non-store retailer from 1 December 2010 to 9 December 2011. License: CC BY 4.0. Retain attribution.

Download the UCI ZIP, extract `Online Retail.xlsx`, then export the worksheet as CSV UTF-8 named `online_retail.csv`. A small illustrative sample is included at `data/online_retail_sample.csv`; it is not the full dataset.

## Tools
- MySQL Server 8.0+
- MySQL Workbench (recommended for import and query execution)
- VS Code (optional for editing scripts/docs)
- Git and GitHub

## Setup in MySQL Workbench
1. Install MySQL Server and MySQL Workbench; connect to your local server.
2. Run `sql/01_create_database_and_staging.sql`.
3. In SCHEMAS, refresh `ecommerce_business`.
4. Right-click `stg_online_retail` → Table Data Import Wizard.
5. Import `data/online_retail_sample.csv` to test, or import the full `online_retail.csv` for final results. Do not import both into the same staging table unless you clear it first.
6. Confirm the eight columns map in this order: InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country.
7. Run scripts 02, 03, then 04 in order. Run query sections in script 04 individually and inspect result grids.

The source date format is `M/D/YYYY H:MM`; the staging table stores source values as text and parses dates using `STR_TO_DATE`.

## Data model
- `stg_online_retail`: imported raw source rows
- `customers`: one row per identified CustomerID
- `products`: one row per StockCode
- `orders`: one row per invoice
- `order_items`: one row per valid invoice line

## Cleaning rules
- Remove exact duplicate source rows.
- Require invoice number, stock code, date, quantity, unit price and country.
- Exclude invoice numbers beginning with C (cancellations).
- Exclude quantity <= 0 and unit price <= 0.
- Keep missing CustomerID orders in overall sales analysis; omit them only from customer-level analysis.
- Revenue = Quantity × UnitPrice (GBP).

## Business questions
1. What are total revenue, completed orders, customers and products?
2. How does revenue change month by month?
3. Which products generate the most revenue?
4. Which countries contribute the most revenue?
5. Who are the highest-value identified customers?
6. What is the average order value?
7. What are the highest-value orders?

## Repository structure
```text
Ecommerce_SQL_Business_Analysis/
├── data/online_retail_sample.csv
├── sql/01_create_database_and_staging.sql
├── sql/02_create_business_tables.sql
├── sql/03_clean_and_load_tables.sql
├── sql/04_business_analysis_queries.sql
├── docs/business_insights_template.md
└── README.md
```

## GitHub
Create a public repository named `ecommerce-business-analysis-sql`. Upload these files. Suggested description: "SQL-based business analysis of the UCI Online Retail dataset using MySQL, including data staging, cleaning, relational tables, joins, aggregate queries and sales insights." Never upload database passwords or credentials.

## Citation
Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33
