USE SphinxRetailDW;
GO

-- 1. Add Foreign Key constraints to enforce referential integrity
IF OBJECT_ID('dbo.FK_fact_Sales_dim_Stores', 'F') IS NULL
    ALTER TABLE dbo.fact_Sales ADD CONSTRAINT FK_fact_Sales_dim_Stores FOREIGN KEY (StoreID) REFERENCES dbo.dim_Stores(StoreID);

IF OBJECT_ID('dbo.FK_fact_Sales_dim_Products', 'F') IS NULL
    ALTER TABLE dbo.fact_Sales ADD CONSTRAINT FK_fact_Sales_dim_Products FOREIGN KEY (ProductID) REFERENCES dbo.dim_Products(ProductID);

IF OBJECT_ID('dbo.FK_fact_Sales_dim_Customers', 'F') IS NULL
    ALTER TABLE dbo.fact_Sales ADD CONSTRAINT FK_fact_Sales_dim_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.dim_Customers(CustomerID);
GO

-- 2. Make TargetMonthDate and Region NOT NULL and add Composite Primary Key on fact_MonthlyTargets
ALTER TABLE dbo.fact_MonthlyTargets ALTER COLUMN TargetMonthDate DATE NOT NULL;
ALTER TABLE dbo.fact_MonthlyTargets ALTER COLUMN Region NVARCHAR(50) NOT NULL;
GO
IF OBJECT_ID('dbo.PK_fact_MonthlyTargets', 'PK') IS NULL
    ALTER TABLE dbo.fact_MonthlyTargets ADD CONSTRAINT PK_fact_MonthlyTargets PRIMARY KEY (TargetMonthDate, Region);
GO

-- 3. Add non-clustered covering index on OrderDate and ShipDate for fast analytical queries
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_fact_Sales_Dates' AND object_id = OBJECT_ID('dbo.fact_Sales'))
    CREATE NONCLUSTERED INDEX IX_fact_Sales_Dates ON dbo.fact_Sales (OrderDate, ShipDate) INCLUDE (StoreID, ProductID, Quantity, UnitPrice, UnitCost, DiscountPct);
GO

-- 4. Verify constraints and view
SELECT fk.name AS ForeignKeyName, OBJECT_NAME(fk.parent_object_id) AS ChildTable, OBJECT_NAME(fk.referenced_object_id) AS ParentTable
FROM sys.foreign_keys fk;
SELECT COUNT(*) AS CleanSalesRows FROM dbo.vw_CleanSales;
GO
