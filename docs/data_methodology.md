# Data Methodology

## 1. Project Overview

Fashion Retail 360° Analytics follows an end-to-end data analytics workflow using Microsoft SQL Server and Power BI.

The project combines an actual product catalogue with synthetically generated customer and transaction data to demonstrate retail business intelligence.

## 2. Data Sources

The project uses two categories of data:

### Actual Product Catalogue

The original men's shirt catalogue contains 1,444 product records, including:
- Brand
- Product title
- Original price
- Sale price

### Synthetic Retail Data

The following datasets were generated for analytical demonstration:

| Dataset | Records |
|---|---:|
| Customers | 500 |
| Calendar dates | 365 |
| Orders | 5,000 |
| Order items | 12,656 |

The transaction period covers January to December 2025.

## 3. Data Pipeline

The analytical workflow consists of the following stages:

### Stage 1: Raw Data Ingestion

The original product catalogue was imported into SQL Server.

The raw source data was retained in the `Men+TShirt` table.

### Stage 2: Staging

The `Stg_Products` table was used as an intermediate layer for preparing the product data.

This separates the original imported data from the cleaned analytical dataset.

### Stage 3: Data Cleaning and Transformation

SQL transformations were used to:
- Trim unwanted whitespace.
- Handle missing and placeholder values.
- Remove currency symbols and thousands separators.
- Convert price values into decimal data types.
- Calculate discount amounts and percentages.
- Create missing-value flags.
- Classify product data quality.

The cleaned records were stored in `DimProduct`.

### Stage 4: Synthetic Data Generation

Customer profiles, calendar dates, orders and order items were generated for analytical demonstration.

The generated transactions were linked to eligible products from the actual product catalogue.

The transaction data includes order status and payment method attributes.

### Stage 5: Data Validation

SQL validation queries were used to examine:
- Record counts.
- Missing values.
- Duplicate staging references.
- Invalid prices.
- Discount calculations.
- Referential integrity.
- Data quality distribution.

### Stage 6: Business Analysis

SQL queries were developed to analyse:
- Overall order performance.
- Delivered revenue.
- Average Order Value.
- Monthly revenue trends.
- Brand performance.
- Customer segment performance.

### Stage 7: Power BI Reporting

The SQL Server database was connected to Power BI Desktop using Import mode.

An analytical data model was created using dimension and fact tables.

Interactive dashboards were developed to explore business performance.

## 4. Database Architecture

The project uses a star-schema-style analytical model.

### Dimension Tables

- `DimProduct`
- `DimCustomer`
- `DimDate`

### Fact Tables

- `FactOrders`
- `FactOrderItems`

### Relationships

| Dimension / Parent | Fact / Child | Relationship |
|---|---|---|
| DimCustomer | FactOrders | One-to-many |
| DimDate | FactOrders | One-to-many |
| FactOrders | FactOrderItems | One-to-many |
| DimProduct | FactOrderItems | One-to-many |

Relationships use single-direction filtering.

## 5. Analytical Metric Definitions

| Metric | Definition |
|---|---|
| Total Orders | Distinct count of all orders |
| Delivered Orders | Distinct count of delivered orders |
| Cancelled Orders | Distinct count of cancelled orders |
| Delivered Revenue | Sum of order-item revenue for delivered orders |
| Units Sold | Sum of quantities from delivered orders |
| Average Order Value | Delivered Revenue / Delivered Orders |
| Cancellation Rate | Cancelled Orders / Total Orders |
| Average Catalogue Discount | Average product discount percentage |

## 6. Important Assumptions and Limitations

1. Product information originates from the actual source catalogue.
2. Customer profiles and transaction records are synthetic.
3. Revenue and sales metrics represent simulated retail activity.
4. Product sale prices are used as unit selling prices in generated transactions.
5. No procurement costs or operating expenses are available.
6. Actual business profitability cannot be established from this dataset.

## 7. Technology Stack

- Microsoft SQL Server Express
- SQL Server Management Studio
- Python
- Pandas
- NumPy
- Power BI Desktop

