CREATE DATABASE IF NOT EXISTS credit_risk_analytics;
USE credit_risk_analytics;

DROP TABLE IF EXISTS loan_portfolio;

CREATE TABLE loan_portfolio (
    LoanID VARCHAR(20),
    BorrowerID VARCHAR(20),
    OriginationVintage VARCHAR(10),
    MonthsOnBook INT,
    LoanPurpose VARCHAR(50),
    CollateralType VARCHAR(50),
    OriginationAmount DECIMAL(15, 2),
    EAD_Outstanding DECIMAL(15, 2),
    FICO_Score INT,
    DTI_Ratio DECIMAL(10, 2),
    LoanGrade VARCHAR(50),
    InterestRate_Pct DECIMAL(10, 2),
    PD_Score DECIMAL(10, 4),
    LGD_Pct DECIMAL(10, 4),
    DaysPastDue INT,
    IFRS9_Stage VARCHAR(50),
    IsDefault INT,
    ExpectedCreditLoss DECIMAL(15, 2),
    FICO_Band VARCHAR(50),
    DTI_Tier VARCHAR(50)
);

-- Fast bulk load (25,000 rows in < 1 second)
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Processed_Credit_Risk_Portfolio.csv'
INTO TABLE loan_portfolio
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Verify full ingestion
SELECT COUNT(*) AS total_loans FROM loan_portfolio;


USE credit_risk_analytics;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Processed_Credit_Risk_Portfolio.csv'
INTO TABLE loan_portfolio
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Verify full 25,000 count
SELECT COUNT(*) AS total_loans FROM loan_portfolio;

select * from loan_portfolio;

USE credit_risk_analytics;

SELECT 
    OriginationVintage,
    COUNT(LoanID) AS Total_Loans,
    ROUND(SUM(EAD_Outstanding), 2) AS Total_Exposure_USD,
    ROUND(AVG(PD_Score) * 100.0, 2) AS Avg_PD_Pct,
    ROUND(SUM(IsDefault) * 100.0 / COUNT(LoanID), 2) AS Default_Rate_Pct,
    ROUND(SUM(ExpectedCreditLoss), 2) AS Required_ECL_Reserve_USD
FROM loan_portfolio
GROUP BY OriginationVintage
ORDER BY OriginationVintage ASC;

SELECT 
    IFRS9_Stage,
    COUNT(LoanID) AS Loan_Count,
    ROUND(SUM(EAD_Outstanding), 2) AS Total_EAD,
    ROUND(SUM(EAD_Outstanding) * 100.0 / (SELECT SUM(EAD_Outstanding) FROM loan_portfolio), 2) AS Exposure_Share_Pct,
    ROUND(SUM(ExpectedCreditLoss), 2) AS Total_ECL_Reserve,
    ROUND(AVG(PD_Score) * 100.0, 2) AS Avg_PD_Pct,
    ROUND(AVG(LGD_Pct) * 100.0, 2) AS Avg_LGD_Pct
FROM loan_portfolio
GROUP BY IFRS9_Stage
ORDER BY IFRS9_Stage ASC;

SELECT 
    FICO_Band,
    DTI_Tier,
    COUNT(LoanID) AS Facility_Count,
    ROUND(SUM(EAD_Outstanding), 2) AS Total_Exposure,
    ROUND(SUM(IsDefault) * 100.0 / COUNT(LoanID), 2) AS Default_Rate_Pct,
    ROUND(SUM(ExpectedCreditLoss), 2) AS Total_ECL_Loss
FROM loan_portfolio
GROUP BY FICO_Band, DTI_Tier
ORDER BY Default_Rate_Pct DESC;