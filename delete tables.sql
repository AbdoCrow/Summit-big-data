USE StarSchemaTaxiDB;
GO

-- 1. Drop Fact table first (removes Foreign Key dependencies)
DROP TABLE IF EXISTS dbo.FactTaxiTrips;
GO

-- 2. Drop Dimension tables
DROP TABLE IF EXISTS dbo.DimVendor;
DROP TABLE IF EXISTS dbo.DimLocation;
DROP TABLE IF EXISTS dbo.DimDate;
DROP TABLE IF EXISTS dbo.DimRateCode;
DROP TABLE IF EXISTS dbo.DimPaymentType;
GO