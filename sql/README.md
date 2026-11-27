# SQL Database & Analytics

This folder contains the SQL scripts used to build, clean, validate, and analyse the Fashion Retail 360° Analytics database using Microsoft SQL Server.

## 1. Database Information

| Property | Details |
|---|---|
| Database | FashionRetailDB |
| Database Engine | Microsoft SQL Server Express |
| Query Tool | SQL Server Management Studio (SSMS) |
| Architecture | Relational database with dimensional modelling |
| Data Model | Star-schema-style analytical model |

## 2. Database Schema

The database contains dimension, fact, staging, and raw data tables.

### Dimension Tables
- **DimProduct:** Product catalogue information, pricing, discounts, and data quality indicators.
- **DimCustomer:** Customer profiles, demographics, location, and customer segments.
- **DimDate:** Calendar attributes for time-based analysis.

### Fact Tables
- **FactOrders:** Order-level information, including customer, date, payment method, and order status.
- **FactOrderItems:** Product-level order details, including quantity, selling price, and line revenue.

### Staging and Raw Tables
- **Men+TShirt:** Imported source product catalogue.
- **Stg_Products:** Staging table used for data preparation and transformation.

## 3. SQL Scripts

| Script | Description |
|---|---|
| `01_create_database.sql` | Creates the FashionRetailDB database. |
| `02_create_raw_table.sql` | Creates the raw product catalogue table. |
| `03_create_staging_table.sql` | Creates the staging table. |
| `04_create_dimension_tables.sql` | Creates dimension tables. |
| `05_create_fact_tables.sql` | Creates fact tables and relationships. |
| `06_data_cleaning.sql` | Cleans product data, converts prices, and calculates discounts. |
| `07_data_validation.sql` | Performs data quality and integrity checks. |
| `08_business_analysis.sql` | Executes business analysis queries. |

## 4. Execution Order

For a fresh database setup, execute the scripts in this order:

1. `01_create_database.sql`
2. `02_create_raw_table.sql`
3. `03_create_staging_table.sql`
4. `04_create_dimension_tables.sql`
5. `05_create_fact_tables.sql`
6. Import the source product catalogue and populate the staging table.
7. Execute `06_data_cleaning.sql` to populate DimProduct.
8. Load customer, date, order, and order-item data.
9. Execute `07_data_validation.sql`.
10. Execute `08_business_analysis.sql`.

**Important:** The schema scripts create database objects; they do not automatically populate the synthetic customer and transaction datasets. The data-loading steps must be completed before running the final validation and analysis scripts.

## 5. Data Cleaning and Transformation

The product data preparation process includes:

- Removing unwanted whitespace.
- Handling missing values and placeholder values such as `NA` and `N/A`.
- Removing currency symbols and thousands separators.
- Converting price fields into decimal data types.
- Calculating discount amount and discount percentage.
- Creating missing-value indicators.
- Classifying product records based on data quality.

## 6. Data Validation

The validation queries cover:

- Source and dimension table record counts.
- Missing values.
- Duplicate staging references.
- Invalid and inconsistent prices.
- Discount calculation accuracy.
- Foreign key integrity.
- Product data quality distribution.
- Repeated brand and product title combinations.

Repeated brand and title combinations are reported for review and are not automatically deleted.

## 7. Business Analysis

The SQL analysis covers:

- Overall order and revenue performance.
- Average Order Value (AOV).
- Monthly delivered revenue.
- Top-performing brands.
- Customer segment performance.

Revenue and sales calculations use delivered orders.

## 8. Data Source and Assumptions

The product catalogue is sourced from actual product data.

Customer profiles, customer segments, orders, and transactions are synthetically generated for analytical demonstration.

Therefore, the revenue, order, and customer performance results represent simulated retail activity rather than actual business performance.

The dataset does not contain procurement costs. Consequently, actual product profitability and profit margins are not calculated.

---

**Project:** Fashion Retail 360° Analytics  
**Database:** FashionRetailDB  
**Technology:** Microsoft SQL Server Express and SSMS
