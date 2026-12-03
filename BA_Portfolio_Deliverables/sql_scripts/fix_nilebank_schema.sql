USE NileBankRiskDW;
GO

-- 1. Add Foreign Key constraints to enforce referential integrity
IF OBJECT_ID('dbo.FK_fact_Loans_dim_Borrowers', 'F') IS NULL
    ALTER TABLE dbo.fact_Loans ADD CONSTRAINT FK_fact_Loans_dim_Borrowers FOREIGN KEY (BorrowerID) REFERENCES dbo.dim_Borrowers(BorrowerID);

IF OBJECT_ID('dbo.FK_fact_Loans_dim_LoanProducts', 'F') IS NULL
    ALTER TABLE dbo.fact_Loans ADD CONSTRAINT FK_fact_Loans_dim_LoanProducts FOREIGN KEY (ProductID) REFERENCES dbo.dim_LoanProducts(ProductID);
GO

-- 2. Add non-clustered index for fast OriginationDate and LoanStatus risk queries
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_fact_Loans_Risk' AND object_id = OBJECT_ID('dbo.fact_Loans'))
    CREATE NONCLUSTERED INDEX IX_fact_Loans_Risk ON dbo.fact_Loans (OriginationDate, LoanStatus) INCLUDE (BorrowerID, ProductID, BranchRegion, LoanAmount, DTI_Ratio, OutstandingBalance);
GO

-- 3. Create analytical reconciliation view
CREATE OR ALTER VIEW dbo.vw_LoanRiskSummary AS
SELECT
    l.LoanID,
    l.OriginationDate,
    YEAR(l.OriginationDate) AS OriginationYear,
    l.BranchRegion,
    p.ProductName,
    b.CreditBand,
    b.EmploymentStatus,
    l.LoanAmount,
    l.InterestRate,
    l.DTI_Ratio,
    CASE WHEN l.DTI_Ratio > 0.45 THEN 'High Risk (>45%)' ELSE 'Standard (<=45%)' END AS DTI_RiskFlag,
    l.LoanStatus,
    l.AmountPaid,
    l.OutstandingBalance,
    CASE WHEN l.LoanStatus = 'Defaulted' THEN l.OutstandingBalance ELSE 0 END AS EAD_Amount
FROM dbo.fact_Loans l
INNER JOIN dbo.dim_Borrowers b ON l.BorrowerID = b.BorrowerID
INNER JOIN dbo.dim_LoanProducts p ON l.ProductID = p.ProductID;
GO

SELECT fk.name AS ForeignKeyName, OBJECT_NAME(fk.parent_object_id) AS ChildTable, OBJECT_NAME(fk.referenced_object_id) AS ParentTable
FROM sys.foreign_keys fk;
SELECT COUNT(*) AS RiskViewRows FROM dbo.vw_LoanRiskSummary;
GO
