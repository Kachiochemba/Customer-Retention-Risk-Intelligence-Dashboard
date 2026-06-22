-- ============================================================
-- KPI AND SEGMENT ANALYSIS
-- ============================================================

-- Attrition rate by risk band
SELECT Churn_Risk_Band, COUNT(*) AS customers, ROUND(AVG(Churn)*100, 2) AS actual_attrition_rate_pct
FROM bank_churners
GROUP BY Churn_Risk_Band
ORDER BY actual_attrition_rate_pct;

-- Core portfolio KPIs
SELECT
    COUNT(*) AS total_customers,
    ROUND(AVG(Churn)*100, 2) AS attrition_rate_pct,
    ROUND(SUM(CASE WHEN Months_Inactive_12_mon <= 2 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS active_customer_ratio_pct,
    ROUND(AVG(Credit_Limit), 2) AS avg_credit_limit,
    ROUND(AVG(Avg_Utilization_Ratio)*100, 2) AS avg_utilisation_pct,
    SUM(Total_Trans_Amt) AS total_transaction_amount,
    ROUND(AVG(Total_Relationship_Count), 2) AS avg_product_relationships,
    ROUND(SUM(CASE WHEN Churn_Risk_Band = 'High' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS high_risk_pct
FROM bank_churners;

-- Attrited vs existing customer comparison
SELECT
    Attrition_Flag,
    ROUND(AVG(Total_Trans_Ct), 2) AS avg_txn_count,
    ROUND(AVG(Total_Revolving_Bal), 2) AS avg_revolving_balance,
    ROUND(AVG(Months_Inactive_12_mon), 2) AS avg_months_inactive,
    ROUND(AVG(Contacts_Count_12_mon), 2) AS avg_contacts,
    ROUND(AVG(Total_Relationship_Count), 2) AS avg_product_count,
    ROUND(AVG(Avg_Utilization_Ratio)*100, 2) AS avg_utilisation_pct
FROM bank_churners
GROUP BY Attrition_Flag;

-- Segment-level attrition rate

-- By income category
SELECT Income_Category, COUNT(*) AS customers, ROUND(AVG(Churn)*100, 2) AS attrition_rate_pct
FROM bank_churners GROUP BY Income_Category ORDER BY attrition_rate_pct DESC;

-- By card category
SELECT Card_Category, COUNT(*) AS customers, ROUND(AVG(Churn)*100, 2) AS attrition_rate_pct
FROM bank_churners GROUP BY Card_Category ORDER BY attrition_rate_pct DESC;

-- By age band
SELECT Age_Band, COUNT(*) AS customers, ROUND(AVG(Churn)*100, 2) AS attrition_rate_pct
FROM bank_churners GROUP BY Age_Band ORDER BY attrition_rate_pct DESC;

-- By customer value class
SELECT Customer_Value_Class, COUNT(*) AS customers, ROUND(AVG(Churn)*100, 2) AS attrition_rate_pct
FROM bank_churners GROUP BY Customer_Value_Class ORDER BY attrition_rate_pct DESC;
