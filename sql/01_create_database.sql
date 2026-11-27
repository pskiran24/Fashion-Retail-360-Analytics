
-- ============================================
-- Fashion Retail 360 Analytics
-- 01 - Database Creation
-- ============================================

USE master;
GO

IF DB_ID('FashionRetailDB') IS NULL
BEGIN
    CREATE DATABASE FashionRetailDB;
END;
GO

USE FashionRetailDB;
GO
