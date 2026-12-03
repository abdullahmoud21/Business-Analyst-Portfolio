IF DB_ID('SphinxRetailDW') IS NOT NULL
BEGIN
    ALTER DATABASE SphinxRetailDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SphinxRetailDW;
END
GO

CREATE DATABASE SphinxRetailDW;
GO

USE SphinxRetailDW;
GO

CREATE TABLE dbo.dim_Stores (
    StoreID INT PRIMARY KEY,
    StoreName NVARCHAR(100),
    Region NVARCHAR(50),
    City NVARCHAR(50),
    StoreType NVARCHAR(50)
);

CREATE TABLE dbo.dim_Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    SubCategory NVARCHAR(50),
    UnitPrice DECIMAL(10,2),
    UnitCost DECIMAL(10,2),
    SupplierName NVARCHAR(100)
);

CREATE TABLE dbo.dim_Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(100),
    CustomerTier NVARCHAR(30),
    Gender NVARCHAR(20),
    AgeGroup NVARCHAR(20),
    City NVARCHAR(50)
);

CREATE TABLE dbo.fact_Sales (
    SaleID INT PRIMARY KEY,
    OrderDate DATE,
    ShipDate DATE,
    StoreID INT,
    CustomerID INT,
    ProductID INT,
    Channel NVARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    UnitCost DECIMAL(10,2),
    DiscountPct DECIMAL(5,4) NULL,
    OrderStatus NVARCHAR(30)
);

CREATE TABLE dbo.fact_MonthlyTargets (
    TargetMonthDate DATE,
    Region NVARCHAR(50),
    RevenueTarget DECIMAL(14,2),
    ProfitTarget DECIMAL(14,2)
);
GO

BULK INSERT dbo.dim_Stores
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_4_SphinxRetail_SQL\dim_Stores.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

BULK INSERT dbo.dim_Products
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_4_SphinxRetail_SQL\dim_Products.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

BULK INSERT dbo.dim_Customers
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_4_SphinxRetail_SQL\dim_Customers.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

BULK INSERT dbo.fact_Sales
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_4_SphinxRetail_SQL\fact_Sales.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', KEEPNULLS, TABLOCK);

BULK INSERT dbo.fact_MonthlyTargets
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_4_SphinxRetail_SQL\fact_MonthlyTargets.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);
GO

SELECT 'dim_Stores' AS TableName, COUNT(*) AS TotalRows FROM dbo.dim_Stores
UNION ALL
SELECT 'dim_Products', COUNT(*) FROM dbo.dim_Products
UNION ALL
SELECT 'dim_Customers', COUNT(*) FROM dbo.dim_Customers
UNION ALL
SELECT 'fact_Sales', COUNT(*) FROM dbo.fact_Sales
UNION ALL
SELECT 'fact_MonthlyTargets', COUNT(*) FROM dbo.fact_MonthlyTargets;
GO
