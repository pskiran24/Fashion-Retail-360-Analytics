# Data Dictionary

## Fashion Retail 360° Analytics

This document describes the main tables, columns, data types and business meanings in the FashionRetailDB database.

## 1. DimCustomer

Stores customer profile and demographic information.

| Column | Data Type | Description |
|---|---|---|
| CustomerKey | INT | Unique customer surrogate key |
| CustomerID | VARCHAR(20) | Customer business identifier |
| CustomerName | NVARCHAR(150) | Customer name |
| Gender | VARCHAR(20) | Customer gender |
| Age | TINYINT | Customer age |
| City | NVARCHAR(100) | Customer city |
| State | NVARCHAR(100) | Customer state |
| CustomerSegment | VARCHAR(30) | Regular, Premium or Budget segment |
| CreatedAt | DATETIME2 | Record creation timestamp |

## 2. DimDate

Stores calendar attributes used for time-based analysis.

| Column | Data Type | Description |
|---|---|---|
| DateKey | INT | Unique date key in YYYYMMDD format |
| FullDate | DATE | Complete calendar date |
| CalendarYear | SMALLINT | Calendar year |
| QuarterNumber | TINYINT | Quarter number |
| QuarterName | VARCHAR(2) | Quarter label |
| MonthNumber | TINYINT | Month number |
| MonthName | VARCHAR(20) | Month name |
| MonthYear | VARCHAR(20) | Month and year display label |
| DayNumber | TINYINT | Day number |
| DayName | VARCHAR(20) | Weekday name |
| IsWeekend | BIT | Indicates whether the date is a weekend |

## 3. DimProduct

Stores cleaned product catalogue information.

| Column | Data Type | Description |
|---|---|---|
| ProductKey | INT | Unique product surrogate key |
| ProductStageID | INT | Reference to staging record |
| Brand | NVARCHAR(150) | Product brand |
| Title | NVARCHAR(500) | Product title |
| OriginalPrice | DECIMAL(12,2) | Original catalogue price |
| SalePrice | DECIMAL(12,2) | Discounted catalogue price |
| DiscountAmount | DECIMAL(12,2) | Difference between original and sale price |
| DiscountPct | DECIMAL(8,2) | Discount percentage |
| HasMissingBrand | BIT | Indicates missing brand |
| HasMissingTitle | BIT | Indicates missing product title |
| HasMissingOriginalPrice | BIT | Indicates missing original price |
| HasMissingSalePrice | BIT | Indicates missing sale price |
| DataQualityStatus | NVARCHAR(100) | Product data quality classification |
| CreatedAt | DATETIME2 | Record creation timestamp |

## 4. FactOrders

Stores order-level transaction information.

| Column | Data Type | Description |
|---|---|---|
| OrderKey | INT | Unique order surrogate key |
| OrderID | VARCHAR(30) | Business order identifier |
| CustomerKey | INT | Reference to DimCustomer |
| OrderDateKey | INT | Reference to DimDate |
| OrderStatus | VARCHAR(30) | Delivered, Shipped, Processing or Cancelled |
| PaymentMethod | VARCHAR(30) | UPI, Card, COD or Net Banking |
| CreatedAt | DATETIME2 | Record creation timestamp |

## 5. FactOrderItems

Stores individual product items associated with each order.

| Column | Data Type | Description |
|---|---|---|
| OrderItemKey | INT | Unique order-item surrogate key |
| OrderKey | INT | Reference to FactOrders |
| ProductKey | INT | Reference to DimProduct |
| Quantity | SMALLINT | Number of units purchased |
| UnitSalePrice | DECIMAL(12,2) | Selling price per unit |
| LineRevenue | DECIMAL(14,2) | Calculated revenue for the order item |

**Calculated column:**

`LineRevenue = Quantity × UnitSalePrice`

## 6. Stg_Products

Stores intermediate product records before transformation.

| Column | Data Type | Description |
|---|---|---|
| Product_Stage_ID | INT | Unique staging record identifier |
| Brand | NVARCHAR(150) | Raw product brand |
| Title | NVARCHAR(500) | Raw product title |
| Original_Price_Raw | NVARCHAR(50) | Original price as imported text |
| Sale_Price_Raw | NVARCHAR(50) | Sale price as imported text |
| Source_File | NVARCHAR(100) | Source file information |
| Loaded_At | DATETIME2 | Staging load timestamp |

## 7. Men+TShirt

Raw imported product catalogue table.

The table contains the original catalogue attributes:

- Brand
- Title
- Original Price
- Sale Price

Refer to the original SQL Server table definition for its exact imported column names and data types.

## 8. Database Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| DimCustomer | FactOrders | One-to-many |
| DimDate | FactOrders | One-to-many |
| FactOrders | FactOrderItems | One-to-many |
| DimProduct | FactOrderItems | One-to-many |
| Stg_Products | DimProduct | One-to-one in the loaded dataset |

## 9. Important Business Definitions

| Term | Definition |
|---|---|
| Revenue | Sum of delivered order-item revenue |
| Units Sold | Sum of delivered order-item quantities |
| AOV | Delivered revenue divided by delivered orders |
| Cancellation Rate | Cancelled orders divided by total orders |
| Average Catalogue Discount | Average discount percentage across products with available discount data |
| Active Customers | Customers with at least one delivered order |

## 10. Data Limitations

- Customer and transaction information is synthetic.
- Product catalogue information comes from actual source data.
- Revenue is calculated using simulated transactions and catalogue sale prices.
- Procurement costs are unavailable; profitability is not calculated.

