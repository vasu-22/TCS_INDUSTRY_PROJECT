-- Data validation queries
SELECT COUNT(*) AS Total_Customers FROM customer_master;
SELECT COUNT(*) AS Total_Calls FROM call_data_record;
SELECT COUNT(*) AS Total_Data_Records FROM data_usage_record;

SELECT 
    ROUND(AVG(Profitability_Score),2) AS Avg_Profitability_Score,
    ROUND(AVG(CLV),2) AS Avg_CLV,
    ROUND(AVG(ROI),2) AS Avg_ROI,
    SUM(Churn_Rate) AS Total_Churned_CustomERS
FROM customer_kpi;

SELECT City, COUNT(*) AS Customer_Count
FROM customer_master
GROUP BY City
ORDER BY Customer_Count DESC;
