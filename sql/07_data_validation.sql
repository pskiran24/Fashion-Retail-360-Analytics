
-- ============================================================
-- Fashion Retail 360 Analytics
-- 07 - Data Validation and Quality Checks
-- ============================================================

USE FashionRetailDB;
GO

/*
    PURPOSE:
    Validate the integrity and quality of the cleaned product data.

    VALIDATIONS:
    1. Total record counts
    2. Missing values
    3. Duplicate product stage references
    4. Invalid prices
    5. Discount calculation accuracy
    6. Foreign key integrity
    7. Data quality distribution
*/

-- ============================================================
-- STEP 1: RECORD COUNT VALIDATION
-- ============================================================

SELECT
    'Stg_Products' AS TableName,
    COUNT(*) AS TotalRecords
FROM dbo.Stg_Products

UNION ALL

SELECT
    'DimProduct',
    COUNT(*)
FROM dbo.DimProduct;
GO

-- ============================================================
-- STEP 2: MISSING VALUE VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS TotalProducts,

    SUM(CASE WHEN Brand IS NULL THEN 1 ELSE 0 END)
        AS MissingBrand,

    SUM(CASE WHEN Title IS NULL THEN 1 ELSE 0 END)
        AS MissingTitle,

    SUM(CASE WHEN OriginalPrice IS NULL THEN 1 ELSE 0 END)
        AS MissingOriginalPrice,

    SUM(CASE WHEN SalePrice IS NULL THEN 1 ELSE 0 END)
        AS MissingSalePrice

FROM dbo.DimProduct;
GO

-- ============================================================
-- STEP 3: DATA QUALITY DISTRIBUTION
-- ============================================================

SELECT
    DataQualityStatus,
    COUNT(*) AS ProductCount,
    CAST(
        COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM dbo.DimProduct), 0)
        AS DECIMAL(6,2)
    ) AS Percentage
FROM dbo.DimProduct
GROUP BY DataQualityStatus
ORDER BY ProductCount DESC;
GO

-- ============================================================
-- STEP 4: DUPLICATE STAGING REFERENCE CHECK
-- ============================================================

SELECT
    ProductStageID,
    COUNT(*) AS DuplicateCount
FROM dbo.DimProduct
GROUP BY ProductStageID
HAVING COUNT(*) > 1;
GO

-- Expected result: No records.

-- ============================================================
-- STEP 5: INVALID PRICE CHECKS
-- ============================================================

-- Check for zero or negative prices

SELECT *
FROM dbo.DimProduct
WHERE OriginalPrice <= 0
   OR SalePrice <= 0;
GO

-- Check for sale prices greater than original prices

SELECT *
FROM dbo.DimProduct
WHERE SalePrice > OriginalPrice;
GO

-- Expected result: No records for either check.

-- ============================================================
-- STEP 6: DISCOUNT CALCULATION VALIDATION
-- ============================================================

SELECT
    ProductKey,
    Brand,
    Title,
    OriginalPrice,
    SalePrice,
    DiscountAmount,
    DiscountPct,

    OriginalPrice - SalePrice AS ExpectedDiscountAmount,

    (
        (OriginalPrice - SalePrice)
        / NULLIF(OriginalPrice, 0)
    ) * 100 AS ExpectedDiscountPct

FROM dbo.DimProduct
WHERE OriginalPrice > 0
  AND SalePrice IS NOT NULL
  AND
  (
      ABS(
          DiscountAmount - (OriginalPrice - SalePrice)
      ) > 0.01

      OR

      ABS(
          DiscountPct -
          (
              (OriginalPrice - SalePrice)
              / NULLIF(OriginalPrice, 0)
          ) * 100
      ) > 0.01
  );
GO

-- Expected result: No records.

-- ============================================================
-- STEP 7: FOREIGN KEY INTEGRITY
-- ============================================================

-- Check whether every product has a valid staging reference

SELECT
    dp.ProductKey,
    dp.ProductStageID
FROM dbo.DimProduct dp
LEFT JOIN dbo.Stg_Products sp
    ON dp.ProductStageID = sp.Product_Stage_ID
WHERE sp.Product_Stage_ID IS NULL;
GO

-- Expected result: No records.

-- ============================================================
-- STEP 8: PRODUCT DISCOUNT SUMMARY
-- ============================================================

SELECT
    MIN(DiscountPct) AS MinimumDiscountPct,
    MAX(DiscountPct) AS MaximumDiscountPct,
    AVG(DiscountPct) AS AverageDiscountPct,
    COUNT(DiscountPct) AS ProductsWithDiscountData
FROM dbo.DimProduct
WHERE DiscountPct IS NOT NULL;
GO

-- ============================================================
-- STEP 9: DUPLICATE BRAND AND TITLE ANALYSIS
-- ============================================================

SELECT
    Brand,
    Title,
    COUNT(*) AS ProductCount
FROM dbo.DimProduct
WHERE Brand IS NOT NULL
  AND Title IS NOT NULL
GROUP BY Brand, Title
HAVING COUNT(*) > 1
ORDER BY ProductCount DESC;
GO

-- Note:
-- Repeated Brand + Title combinations are reported for review.
-- They are not automatically treated as duplicate records.

-- ============================================================
-- END OF VALIDATION SCRIPT
-- ============================================================
