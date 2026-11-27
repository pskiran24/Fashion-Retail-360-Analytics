# Fashion Retail 360° Analytics

An end-to-end retail business intelligence project built using **Microsoft SQL Server, Python, and Power BI** to analyse product performance, sales trends, customer behaviour, and payment patterns.

## Project Overview

Fashion Retail 360° Analytics transforms a product catalogue and simulated retail transactions into an interactive business intelligence solution.

The project covers the complete analytics workflow, including data preparation, database design, SQL analysis, data modelling, DAX measures, and interactive dashboard development.
<img width="1332" height="746" alt="executive_overview" src="https://github.com/user-attachments/assets/0251dc27-eeb8-43cc-9dd7-c80051ee47e3" />
<img width="1332" height="747" alt="product_brand_analytics" src="https://github.com/user-attachments/assets/d46c0118-44d6-4b72-aa7c-1f8398e48ae2" />
<img width="1320" height="743" alt="customer_analytics" src="https://github.com/user-attachments/assets/dc60cabf-baa9-4242-a3f0-931f775dd61d" />

## Business Objectives

- Analyse overall retail revenue and order performance.
- Identify top-performing brands and products.
- Understand catalogue pricing and discount patterns.
- Evaluate customer segments and geographical distribution.
- Analyse payment preferences and order statuses.
- Present actionable insights through interactive Power BI dashboards.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Synthetic data generation and data preparation |
| Microsoft SQL Server Express | Relational database |
| SQL | Data cleaning, validation and business analysis |
| Power BI Desktop | Data modelling and interactive dashboards |
| DAX | KPI calculations and analytical measures |
| GitHub | Version control and project documentation |

## Dataset Description

This project combines actual product catalogue data with synthetically generated retail transactions.

| Dataset | Records | Description |
|---|---:|---|
| Product catalogue | 1,444 | Men's clothing product information |
| Customers | 500 | Synthetically generated customer profiles |
| Orders | 5,000 | Synthetically generated transactions |
| Order items | 12,656 | Product-level order details |
| Date dimension | 365 | Calendar dates for 2025 |

**Data transparency:** The product catalogue is based on actual source data. Customer profiles, orders and transactions are synthetically generated for analytical demonstration. Revenue and sales insights represent simulated retail activity, not actual business performance.

## Database Architecture

The project uses a relational star-schema-oriented design.

### Dimension Tables
- `DimProduct`
- `DimCustomer`
- `DimDate`

### Fact Tables
- `FactOrders`
- `FactOrderItems`

### Staging Table
- `Stg_Products`

The raw imported product catalogue is retained separately for traceability.

## Power BI Dashboard

The report contains three analytical pages.

### 1. Executive Overview
- Delivered Revenue
- Total Orders
- Average Order Value
- Units Sold
- Delivered Orders
- Cancellation Rate
- Monthly Delivered Revenue
- Order Status Distribution
- Orders by Payment Method

### 2. Product & Brand Analytics
- Top 10 Brands by Delivered Revenue
- Top 10 Brands by Units Sold
- Top 10 Products by Delivered Revenue
- Average Catalogue Discount by Brand
- Brand Pricing vs Sales Performance
- Delivered Revenue by Brand

### 3. Customer Analytics
- Total Customers
- Active Customers
- Revenue per Active Customer
- Average Customer Age
- Delivered Revenue by Customer Segment
- Top 10 Cities by Customer Count
- Customer Distribution by Age Group
- Payment Method Distribution by Customer Segment
- Top 10 Customers by Delivered Revenue

## Key Business Metrics

| Metric | Result |
|---|---:|
| Total Orders | 5,000 |
| Delivered Orders | 3,927 |
| Cancelled Orders | 258 |
| Delivered Revenue | ₹2,06,06,709 |
| Average Order Value | ₹5,247.44 |
| Units Sold | 19,851 |
| Cancellation Rate | 5.16% |

These metrics are calculated from the simulated transaction dataset.

## Analytical Findings

- July recorded the highest monthly delivered revenue.
- February recorded the lowest monthly delivered revenue.
- Regular customers contributed the largest delivered revenue among the three customer segments.
- ARMANI EXCHANGE generated the highest delivered revenue among brands.
- The Indian Garage Co. led in units sold among brands.

## Important Business Definitions

- **Delivered Revenue:** Revenue from delivered orders only.
- **Average Order Value:** Delivered Revenue divided by Delivered Orders.
- **Active Customers:** Customers with at least one delivered order.
- **Cancellation Rate:** Cancelled Orders divided by Total Orders.
- **Average Catalogue Discount:** Average listed discount percentage across valid catalogue records.

Profitability and profit margin are not calculated because product procurement costs are not available.

## Project Structure

```text
Fashion-Retail-360-Analytics/
│
├── data/
├── sql/
├── powerbi/
├── screenshots/
├── docs/
├── README.md
└── .gitignore
```

## Future Improvements

- Automate data ingestion and transformation.
- Implement scheduled data refresh.
- Integrate a cloud-hosted database.
- Develop advanced customer segmentation.
- Add forecasting and predictive analytics.
- Introduce product profitability analysis when cost data becomes available.

## Author

**Kiran P S**

M.Tech – Data Science

Interests: Data Analytics, Business Intelligence, Machine Learning and AI.

---

*This project was developed for learning, portfolio demonstration, and business intelligence practice.*
