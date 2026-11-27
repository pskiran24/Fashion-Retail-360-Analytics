
-- ============================================================
-- Fashion Retail 360 Analytics
-- 08 - Business Analysis Queries
-- ============================================================

USE FashionRetailDB;
GO

/*
    PURPOSE:
    Perform business analysis on simulated retail transactions.

    IMPORTANT:
    The product catalogue is sourced from actual product data.
    Customer profiles, orders and transactions are synthetic.
    Revenue results represent simulated retail activity.
*/

-- ============================================================
-- ANALYSIS 1: OVERALL BUSINESS PERFORMANCE
-- ============================================================

SELECT
    COUNT(DISTINCT fo.OrderKey) AS TotalOrders,

    COUNT(DISTINCT CASE
        WHEN fo.OrderStatus = 'Delivered'
        THEN fo.OrderKey
    END) AS DeliveredOrders,

    COUNT(DISTINCT CASE
        WHEN fo.OrderStatus = 'Cancelled'
        THEN fo.OrderKey
    END) AS CancelledOrders,

    SUM(CASE
        WHEN fo.OrderStatus = 'Delivered'
        THEN foi.Quantity
        ELSE 0
    END) AS DeliveredUnits,

    SUM(CASE
        WHEN fo.OrderStatus = 'Delivered'
        THEN foi.LineRevenue
        ELSE 0
    END) AS DeliveredRevenue

FROM dbo.FactOrders fo
LEFT JOIN dbo.FactOrderItems foi
    ON fo.OrderKey = foi.OrderKey;
GO

-- ============================================================
-- ANALYSIS 2: AVERAGE ORDER VALUE (AOV)
-- ============================================================

SELECT
    CAST(
        SUM(foi.LineRevenue) /
        NULLIF(COUNT(DISTINCT fo.OrderKey), 0)
        AS DECIMAL(14,2)
    ) AS AverageOrderValue

FROM dbo.FactOrders fo
INNER JOIN dbo.FactOrderItems foi
    ON fo.OrderKey = foi.OrderKey

WHERE fo.OrderStatus = 'Delivered';
GO

-- ============================================================
-- ANALYSIS 3: MONTHLY DELIVERED REVENUE
-- ============================================================

SELECT
    dd.CalendarYear,
    dd.MonthNumber,
    dd.MonthName,
    dd.MonthYear,

    COUNT(DISTINCT fo.OrderKey) AS DeliveredOrders,

    SUM(foi.Quantity) AS UnitsSold,

    SUM(foi.LineRevenue) AS DeliveredRevenue

FROM dbo.FactOrders fo

INNER JOIN dbo.FactOrderItems foi
    ON fo.OrderKey = foi.OrderKey

INNER JOIN dbo.DimDate dd
    ON fo.OrderDateKey = dd.DateKey

WHERE fo.OrderStatus = 'Delivered'

GROUP BY
    dd.CalendarYear,
    dd.MonthNumber,
    dd.MonthName,
    dd.MonthYear

ORDER BY
    dd.CalendarYear,
    dd.MonthNumber;
GO

-- ============================================================
-- ANALYSIS 4: TOP 10 BRANDS BY DELIVERED REVENUE
-- ============================================================

SELECT TOP 10
    dp.Brand,

    SUM(foi.LineRevenue) AS DeliveredRevenue,

    SUM(foi.Quantity) AS UnitsSold,

    COUNT(DISTINCT fo.OrderKey) AS DeliveredOrders

FROM dbo.FactOrders fo

INNER JOIN dbo.FactOrderItems foi
    ON fo.OrderKey = foi.OrderKey

INNER JOIN dbo.DimProduct dp
    ON foi.ProductKey = dp.ProductKey

WHERE fo.OrderStatus = 'Delivered'
  AND dp.Brand IS NOT NULL

GROUP BY
    dp.Brand

ORDER BY
    DeliveredRevenue DESC;
GO

-- ============================================================
-- ANALYSIS 5: CUSTOMER SEGMENT PERFORMANCE
-- ============================================================

SELECT
    dc.CustomerSegment,

    COUNT(DISTINCT fo.CustomerKey) AS ActiveCustomers,

    COUNT(DISTINCT fo.OrderKey) AS DeliveredOrders,

    SUM(foi.Quantity) AS UnitsSold,

    SUM(foi.LineRevenue) AS DeliveredRevenue

FROM dbo.FactOrders fo

INNER JOIN dbo.FactOrderItems foi
    ON fo.OrderKey = foi.OrderKey

INNER JOIN dbo.DimCustomer dc
    ON fo.CustomerKey = dc.CustomerKey

WHERE fo.OrderStatus = 'Delivered'

GROUP BY
    dc.CustomerSegment

ORDER BY
    DeliveredRevenue DESC;
GO

-- ============================================================
-- END OF BUSINESS ANALYSIS SCRIPT
-- ============================================================
