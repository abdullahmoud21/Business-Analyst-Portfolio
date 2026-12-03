IF DB_ID('NileBankRiskDW') IS NOT NULL
BEGIN
    ALTER DATABASE NileBankRiskDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE NileBankRiskDW;
END
GO

CREATE DATABASE NileBankRiskDW;
GO

USE NileBankRiskDW;
GO

CREATE TABLE dbo.dim_LoanProducts (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    BaseInterestRate DECIMAL(5,4),
    MaxTermMonths INT
);

CREATE TABLE dbo.dim_Borrowers (
    BorrowerID INT PRIMARY KEY,
    FullName NVARCHAR(100),
    AgeGroup NVARCHAR(20),
    EmploymentStatus NVARCHAR(50),
    AnnualIncome DECIMAL(12,2),
    CreditScore INT,
    CreditBand NVARCHAR(30),
    City NVARCHAR(50)
);

CREATE TABLE dbo.fact_Loans (
    LoanID INT PRIMARY KEY,
    OriginationDate DATE,
    BorrowerID INT,
    ProductID INT,
    BranchRegion NVARCHAR(50),
    LoanAmount DECIMAL(12,2),
    TermMonths INT,
    InterestRate DECIMAL(5,4),
    DTI_Ratio DECIMAL(5,2),
    LoanStatus NVARCHAR(30),
    AmountPaid DECIMAL(12,2),
    OutstandingBalance DECIMAL(12,2)
);
GO

BULK INSERT dbo.dim_LoanProducts
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_5_NileBank_Risk\dim_LoanProducts.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

BULK INSERT dbo.dim_Borrowers
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_5_NileBank_Risk\dim_Borrowers.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

BULK INSERT dbo.fact_Loans
FROM 'C:\Users\pc\OneDrive\Desktop\PowerBI_Portfolios\Project_5_NileBank_Risk\fact_Loans.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);
GO

SELECT 'dim_LoanProducts' AS TableName, COUNT(*) AS TotalRows FROM dbo.dim_LoanProducts
UNION ALL
SELECT 'dim_Borrowers', COUNT(*) FROM dbo.dim_Borrowers
UNION ALL
SELECT 'fact_Loans', COUNT(*) FROM dbo.fact_Loans;
GO
