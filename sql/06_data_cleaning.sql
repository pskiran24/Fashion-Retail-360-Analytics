
-- ============================================================
-- Fashion Retail 360 Analytics
-- 06 - Product Data Cleaning and Transformation
-- ============================================================

USE FashionRetailDB;
GO

/*
    PURPOSE:
    1. Read raw product records from Stg_Products.
    2. Clean Brand and Title columns.
    3. Remove currency symbols and commas from price columns.
    4. Convert prices into DECIMAL values.
    5. Calculate discount amount and percentage.
    6. Create missing-value indicators.
    7. Classify product data quality.
    8. Insert cleaned records into DimProduct.

    SOURCE TABLE: dbo.Stg_Products
    TARGET TABLE: dbo.DimProduct

    NOTE:
    Customer, order and transaction data are synthetic.
    Product catalogue data comes from the source catalogue.
*/

-- ============================================================
-- STEP 1: CLEAN AND TRANSFORM STAGING DATA
-- ============================================================

;WITH CleanedProducts AS
(
    SELECT
        Product_Stage_ID,

        -- Clean Brand
        CASE
            WHEN UPPER(LTRIM(RTRIM(Brand))) IN ('NA', 'N/A', '')
                THEN NULL
            ELSE LTRIM(RTRIM(Brand))
        END AS CleanBrand,

        -- Clean Product Title
        CASE
            WHEN UPPER(LTRIM(RTRIM(Title))) IN ('NA', 'N/A', '')
                THEN NULL
            ELSE LTRIM(RTRIM(Title))
        END AS CleanTitle,

        -- Clean and convert Original Price
        TRY_CONVERT(
            DECIMAL(12,2),
            NULLIF(
                REPLACE(
                    REPLACE(
                        LTRIM(RTRIM(Original_Price_Raw)),
                        N'₹', ''
                    ),
                    ',', ''
                ),
                ''
            )
        ) AS CleanOriginalPrice,

        -- Clean and convert Sale Price
        TRY_CONVERT(
            DECIMAL(12,2),
            NULLIF(
                REPLACE(
                    REPLACE(
                        LTRIM(RTRIM(Sale_Price_Raw)),
                        N'₹', ''
                    ),
                    ',', ''
                ),
                ''
            )
        ) AS CleanSalePrice

    FROM dbo.Stg_Products
),

-- ============================================================
-- STEP 2: CALCULATE DISCOUNT METRICS
-- ============================================================

CalculatedProducts AS
(
    SELECT
        Product_Stage_ID,
        CleanBrand,
        CleanTitle,
        CleanOriginalPrice,
        CleanSalePrice,

        CASE
            WHEN CleanOriginalPrice > 0
                 AND CleanSalePrice IS NOT NULL
            THEN CleanOriginalPrice - CleanSalePrice
            ELSE NULL
        END AS DiscountAmount,

        CASE
            WHEN CleanOriginalPrice > 0
                 AND CleanSalePrice IS NOT NULL
            THEN
                (
                    (CleanOriginalPrice - CleanSalePrice)
                    / CleanOriginalPrice
                ) * 100
            ELSE NULL
        END AS DiscountPct

    FROM CleanedProducts
)

-- ============================================================
-- STEP 3: INSERT CLEANED DATA INTO DIMPRODUCT
-- ============================================================

INSERT INTO dbo.DimProduct
(
    ProductStageID,
    Brand,
    Title,
    OriginalPrice,
    SalePrice,
    DiscountAmount,
    DiscountPct,
    HasMissingBrand,
    HasMissingTitle,
    HasMissingOriginalPrice,
    HasMissingSalePrice,
    DataQualityStatus
)

SELECT
    cp.Product_Stage_ID,
    cp.CleanBrand,
    cp.CleanTitle,
    cp.CleanOriginalPrice,
    cp.CleanSalePrice,
    cp.DiscountAmount,
    cp.DiscountPct,

    -- Missing-value flags
    CASE
        WHEN cp.CleanBrand IS NULL THEN 1
        ELSE 0
    END AS HasMissingBrand,

    CASE
        WHEN cp.CleanTitle IS NULL THEN 1
        ELSE 0
    END AS HasMissingTitle,

    CASE
        WHEN cp.CleanOriginalPrice IS NULL THEN 1
        ELSE 0
    END AS HasMissingOriginalPrice,

    CASE
        WHEN cp.CleanSalePrice IS NULL THEN 1
        ELSE 0
    END AS HasMissingSalePrice,

    -- Data quality classification
    CASE
        WHEN cp.CleanBrand IS NULL
             OR cp.CleanTitle IS NULL
            THEN 'Incomplete Product Information'

        WHEN cp.CleanOriginalPrice IS NULL
             OR cp.CleanSalePrice IS NULL
            THEN 'Missing Price Information'

        WHEN cp.CleanSalePrice > cp.CleanOriginalPrice
            THEN 'Sale Price Exceeds Original Price'

        ELSE 'Complete'
    END AS DataQualityStatus

FROM CalculatedProducts cp

-- Prevent duplicate insertion when script is rerun
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DimProduct dp
    WHERE dp.ProductStageID = cp.Product_Stage_ID
);
GO

-- ============================================================
-- STEP 4: DISPLAY TRANSFORMATION SUMMARY
-- ============================================================

SELECT
    COUNT(*) AS TotalProducts,
    SUM(CASE WHEN HasMissingBrand = 1 THEN 1 ELSE 0 END)
        AS MissingBrands,
    SUM(CASE WHEN HasMissingTitle = 1 THEN 1 ELSE 0 END)
        AS MissingTitles,
    SUM(CASE WHEN HasMissingOriginalPrice = 1 THEN 1 ELSE 0 END)
        AS MissingOriginalPrices,
    SUM(CASE WHEN HasMissingSalePrice = 1 THEN 1 ELSE 0 END)
        AS MissingSalePrices
FROM dbo.DimProduct;
GO

-- ============================================================
-- STEP 5: DATA QUALITY DISTRIBUTION
-- ============================================================

SELECT
    DataQualityStatus,
    COUNT(*) AS ProductCount
FROM dbo.DimProduct
GROUP BY DataQualityStatus
ORDER BY ProductCount DESC;
GO

-- ============================================================
-- END OF SCRIPT
-- ============================================================
