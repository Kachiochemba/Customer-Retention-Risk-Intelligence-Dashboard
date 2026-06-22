-- ============================================================
-- DATA PROFILING AND CLEANING
-- ============================================================

CREATE DATABASE bank_churn;
USE bank_churn;
SET SQL_SAFE_UPDATES = 0;

-- Data checks to confirm import completed and data types are correct
DESCRIBE bank_churners;
SELECT COUNT(*) FROM bank_churners;

SELECT MIN(Avg_Utilization_Ratio), MAX(Avg_Utilization_Ratio), AVG(Avg_Utilization_Ratio)
FROM bank_churners;

-- Check for duplicate customers
SELECT CLIENTNUM, COUNT(*) AS cnt
FROM bank_churners
GROUP BY CLIENTNUM
HAVING cnt > 1;

-- Check for unknown placeholder values
SELECT
    SUM(CASE WHEN Education_Level = 'Unknown' THEN 1 ELSE 0 END) AS unknown_education,
    SUM(CASE WHEN Income_Category = 'Unknown' THEN 1 ELSE 0 END) AS unknown_income,
    SUM(CASE WHEN Marital_Status = 'Unknown' THEN 1 ELSE 0 END) AS unknown_marital
FROM bank_churners;

-- Check for nulls
SELECT
  SUM(CASE WHEN CLIENTNUM IS NULL THEN 1 ELSE 0 END) AS null_id,
  SUM(CASE WHEN Customer_Age IS NULL THEN 1 ELSE 0 END) AS null_age,
  SUM(CASE WHEN Credit_Limit IS NULL THEN 1 ELSE 0 END) AS null_credit,
  SUM(CASE WHEN Total_Trans_Amt IS NULL THEN 1 ELSE 0 END) AS null_txn
FROM bank_churners;

-- Check for whitespace
SELECT DISTINCT Education_Level, LENGTH(Education_Level) AS len, LENGTH(TRIM(Education_Level)) AS trimmed_len
FROM bank_churners
ORDER BY Education_Level;

-- Check for duplicate/inconsistent labels
SELECT DISTINCT Marital_Status FROM bank_churners ORDER BY Marital_Status;
SELECT DISTINCT Income_Category FROM bank_churners ORDER BY Income_Category;
SELECT DISTINCT Card_Category FROM bank_churners ORDER BY Card_Category;
SELECT DISTINCT Attrition_Flag FROM bank_churners ORDER BY Attrition_Flag;
SELECT DISTINCT Gender FROM bank_churners ORDER BY Gender;

-- Check for outliers
SELECT
    MIN(Credit_Limit), MAX(Credit_Limit), AVG(Credit_Limit),
    MIN(Total_Trans_Amt), MAX(Total_Trans_Amt), AVG(Total_Trans_Amt)
FROM bank_churners;
