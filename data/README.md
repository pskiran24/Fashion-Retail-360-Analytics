# Dataset Documentation

This folder contains documentation about the datasets used in the Fashion Retail 360° Analytics project.

## 1. Product Catalogue Dataset

**Data type:** Actual source product data

The project uses a men's shirt product catalogue containing 1,444 product records.

| Attribute | Description |
|---|---|
| Brand | Product brand |
| Title | Product title or description |
| Original Price | Original catalogue price |
| Sale Price | Discounted catalogue price |

### Data Preparation

The product catalogue was processed using SQL Server.

Key preparation steps:
- Removed unwanted whitespace.
- Handled missing and placeholder values.
- Converted currency-formatted prices into numeric values.
- Calculated discount amount and discount percentage.
- Created data quality indicators.

After data quality assessment, 1,428 products had valid brand, title and sale-price information.

## 2. Customer Dataset

**Data type:** Synthetically generated

The customer dataset contains 500 generated customer profiles.

Attributes include:
- Customer ID
- Customer name
- Gender
- Age
- City
- State
- Customer segment

Customer segments include Regular, Premium and Budget.

These records are simulated for analytical demonstration and do not represent actual customers.

## 3. Date Dataset

**Data type:** Generated calendar dimension

The date dimension contains 365 dates covering:

**January 1, 2025 – December 31, 2025**

Calendar attributes include year, quarter, month, day, weekday and weekend indicators.

## 4. Orders and Transaction Dataset

**Data type:** Synthetically generated

| Attribute | Value |
|---|---:|
| Total orders | 5,000 |
| Total customers | 500 |
| Order period | Jan–Dec 2025 |
| Order items | 12,656 |
| Total units | 25,284 |

Order statuses:
- Delivered
- Shipped
- Processing
- Cancelled

Payment methods:
- UPI
- Card
- Cash on Delivery (COD)
- Net Banking

Product selling prices are derived from the source product catalogue. Customer orders and transactions are simulated.

## 5. Data Usage and Limitations

- The product catalogue is actual source data.
- Customer profiles, orders and transactions are synthetic.
- Revenue and sales metrics represent simulated retail activity.
- The dataset is intended for SQL, Power BI and business analytics demonstrations.
- No procurement-cost information is available; therefore, actual profitability and profit margins are not calculated.

## 6. Reproducibility

Refer to the `sql/` folder for database creation, data cleaning, validation and business analysis scripts.

The original source catalogue and synthetic data-generation process should be obtained from their respective authorized sources or recreated before rebuilding the database.

