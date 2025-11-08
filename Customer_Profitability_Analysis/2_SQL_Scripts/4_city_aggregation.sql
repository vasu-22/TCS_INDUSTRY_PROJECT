-- City-level aggregation for reporting and visualization
SELECT 
    cm.City,
    cm.Contract,
    ROUND(AVG(ck.Profitability_Score),2) AS Avg_Profitability,
    ROUND(AVG(ck.CLV),2) AS Avg_CLV,
    ROUND(AVG(ck.ROI),2) AS Avg_ROI,
    ROUND(SUM(ck.Churn_Rate)/COUNT(*),2) AS City_Churn_Rate
FROM customer_kpi ck
JOIN customer_master cm ON ck.Customer_ID = cm.Customer_ID
GROUP BY cm.City, cm.Contract
ORDER BY Avg_Profitability DESC;
