# Power BI Dashboard Guide

## Fashion Retail 360° Analytics

This document describes the interactive Power BI report developed using the FashionRetailDB database.

The report contains three analytical pages:

1. Executive Overview
2. Product & Brand Analytics
3. Customer Analytics

---

## 1. Executive Overview

### Purpose

Provides a high-level overview of simulated retail performance across the January–December 2025 transaction period.

### Key Performance Indicators

| KPI | Description |
|---|---|
| Delivered Revenue | Revenue generated from delivered orders |
| Total Orders | Total number of orders across all statuses |
| Average Order Value | Delivered revenue divided by delivered orders |
| Units Sold | Total units in delivered orders |
| Delivered Orders | Number of successfully delivered orders |
| Cancellation Rate | Cancelled orders as a percentage of total orders |

### Visualizations

- Monthly Delivered Revenue: Tracks revenue trends across the year.
- Order Status Distribution: Shows the distribution of delivered, shipped, processing and cancelled orders.
- Payment Method Analysis: Compares orders across payment methods.

### Interactive Filters

- Order Date Range
- Customer Segment
- Payment Method

### Business Questions

- How much revenue was generated from delivered orders?
- How does revenue change month over month?
- What proportion of orders were cancelled?
- Which payment methods are most frequently used?

---

## 2. Product & Brand Analytics

### Purpose

Analyses product catalogue characteristics and simulated sales performance across brands and products.

### Key Performance Indicators

| KPI | Description |
|---|---|
| Total Brands | Distinct non-missing product brands |
| Total Products | Number of product records |
| Average Catalogue Discount | Average discount percentage across products with available discount data |

### Visualizations

- Top 10 Brands by Delivered Revenue
- Top 10 Brands by Units Sold
- Top 10 Products by Delivered Revenue
- Average Catalogue Discount by Brand
- Brand Pricing vs Sales Performance
- Top 10 Brands Revenue Contribution

### Interactive Filter

- Brand dropdown slicer

### Business Questions

- Which brands generate the highest simulated revenue?
- Which brands sell the most units?
- Which products contribute most to delivered revenue?
- How do catalogue prices relate to sales performance?
- How do catalogue discounts vary across brands?

---

## 3. Customer Analytics

### Purpose

Examines simulated customer demographics, segment performance, location and purchasing behaviour.

### Key Performance Indicators

| KPI | Description |
|---|---|
| Total Customers | Total customer profiles |
| Active Customers | Customers with at least one delivered order |
| Revenue per Active Customer | Delivered revenue divided by active customers |
| Average Customer Age | Average age of customer profiles |

### Visualizations

- Revenue by Customer Segment
- Top 10 Cities by Customer Count
- Customer Distribution by Age Group
- Payment Method by Customer Segment
- Top 10 Customers by Delivered Revenue

### Interactive Filters

- Gender
- Customer Segment

### Business Questions

- Which customer segment contributes the most simulated revenue?
- How are customers distributed across cities?
- Which age groups have the highest customer representation?
- How do payment preferences vary by customer segment?
- Which customers contribute the most delivered revenue?

---

## 4. Data Model

The Power BI report uses five imported SQL Server tables:

- DimCustomer
- DimDate
- DimProduct
- FactOrders
- FactOrderItems

The model uses active, single-direction, one-to-many relationships.

The date dimension is marked as the date table using `FullDate`.

---

## 5. Metric Definitions and Reporting Rules

- Revenue and units sold include delivered orders only.
- Total Orders includes all order statuses.
- Average Order Value uses delivered revenue divided by delivered orders.
- Cancellation Rate uses cancelled orders divided by total orders.
- Product catalogue discount metrics are calculated from the available product catalogue data.
- Customer and transaction metrics are based on synthetic records.

---

## 6. Data Source Disclosure

The product catalogue originates from actual product data.

Customer profiles, customer segments, orders and transactions are synthetically generated for analytical demonstration.

All revenue and sales performance insights therefore represent simulated retail activity, not actual business performance.

The dataset does not contain procurement costs. Actual profitability and profit margins are not calculated.

---

## 7. Technology

- Microsoft Power BI Desktop
- Microsoft SQL Server Express
- DAX
- Power Query
- SQL

