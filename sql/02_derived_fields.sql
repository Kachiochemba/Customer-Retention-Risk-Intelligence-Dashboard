-- ============================================================
-- DERIVED FIELDS
-- ============================================================

-- Numeric churn flag
ALTER TABLE bank_churners ADD COLUMN Churn INT;
UPDATE bank_churners
SET Churn = CASE WHEN Attrition_Flag = 'Attrited Customer' THEN 1 ELSE 0 END;

-- Age band
ALTER TABLE bank_churners ADD COLUMN Age_Band VARCHAR(10);
UPDATE bank_churners
SET Age_Band = CASE
    WHEN Customer_Age < 30 THEN '<30'
    WHEN Customer_Age BETWEEN 30 AND 39 THEN '30-39'
    WHEN Customer_Age BETWEEN 40 AND 49 THEN '40-49'
    WHEN Customer_Age BETWEEN 50 AND 59 THEN '50-59'
    ELSE '60+'
END;

-- Utilisation category
ALTER TABLE bank_churners ADD COLUMN Utilisation_Category VARCHAR(20);
UPDATE bank_churners
SET Utilisation_Category = CASE
    WHEN Avg_Utilization_Ratio = 0 THEN 'None (0%)'
    WHEN Avg_Utilization_Ratio <= 0.3 THEN 'Low (0-30%)'
    WHEN Avg_Utilization_Ratio <= 0.7 THEN 'Moderate (30-70%)'
    ELSE 'High (70-100%)'
END;

-- Transaction frequency category
ALTER TABLE bank_churners ADD COLUMN Txn_Frequency_Category VARCHAR(20);
UPDATE bank_churners
SET Txn_Frequency_Category = CASE
    WHEN Total_Trans_Ct < 30 THEN 'Low (<30)'
    WHEN Total_Trans_Ct <= 60 THEN 'Medium (30-60)'
    WHEN Total_Trans_Ct <= 90 THEN 'High (60-90)'
    ELSE 'Very High (90+)'
END;

-- Sense check on the bands created so far
SELECT Customer_Age, Age_Band, Avg_Utilization_Ratio, Utilisation_Category, Total_Trans_Ct, Txn_Frequency_Category
FROM bank_churners
LIMIT 10;

-- Customer value class — percentile rank on credit limit and transaction amount
ALTER TABLE bank_churners ADD COLUMN Value_Score DOUBLE;
UPDATE bank_churners b
JOIN (
    SELECT CLIENTNUM,
           PERCENT_RANK() OVER (ORDER BY Credit_Limit) AS credit_pct,
           PERCENT_RANK() OVER (ORDER BY Total_Trans_Amt) AS txn_pct
    FROM bank_churners
) ranked ON b.CLIENTNUM = ranked.CLIENTNUM
SET b.Value_Score = (ranked.credit_pct * 0.5) + (ranked.txn_pct * 0.5);

ALTER TABLE bank_churners ADD COLUMN Customer_Value_Class VARCHAR(15);
UPDATE bank_churners
SET Customer_Value_Class = CASE
    WHEN Value_Score <= 0.33 THEN 'Low Value'
    WHEN Value_Score <= 0.66 THEN 'Mid Value'
    ELSE 'High Value'
END;

-- Risk score — one point per risk factor present
ALTER TABLE bank_churners ADD COLUMN Risk_Points INT;
UPDATE bank_churners
SET Risk_Points =
    (CASE WHEN Months_Inactive_12_mon >= 3 THEN 1 ELSE 0 END) +
    (CASE WHEN Contacts_Count_12_mon >= 4 THEN 1 ELSE 0 END) +
    (CASE WHEN Total_Relationship_Count <= 2 THEN 1 ELSE 0 END) +
    (CASE WHEN Total_Trans_Ct < 45 THEN 1 ELSE 0 END) +
    (CASE WHEN Avg_Utilization_Ratio < 0.1 THEN 1 ELSE 0 END);

ALTER TABLE bank_churners ADD COLUMN Churn_Risk_Band VARCHAR(10);
UPDATE bank_churners
SET Churn_Risk_Band = CASE
    WHEN Risk_Points <= 1 THEN 'Low'
    WHEN Risk_Points <= 3 THEN 'Medium'
    ELSE 'High'
END;
