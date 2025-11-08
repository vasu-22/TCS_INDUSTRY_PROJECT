-- Calculate KPIs and populate customer_kpi table
INSERT INTO customer_kpi (Customer_ID, Profitability_Score, CLV, ROI, Churn_Rate)
SELECT 
    c.Customer_ID,
    ROUND(AVG((
        (COALESCE(cd.Call_Revenue, 0) + COALESCE(du.Data_Revenue, 0)
        - (COALESCE(cd.Total_Long_Distance_Charges, 0) + COALESCE(du.Total_Extra_Data_Charges, 0)))
        / NULLIF((COALESCE(du.Total_Charges, 0) + COALESCE(cd.Total_Long_Distance_Charges, 0)), 0)
    ) * 100), 2) AS Profitability_Score,
    ROUND(AVG(du.Monthly_Charge) * COALESCE(c.Tenure_in_Months,0), 2) AS CLV,
    ROUND(AVG((
        (COALESCE(du.Total_Charges, 0) - 
         (COALESCE(du.Total_Extra_Data_Charges, 0) + COALESCE(cd.Total_Long_Distance_Charges, 0)))
        / NULLIF((COALESCE(du.Total_Extra_Data_Charges, 0) + COALESCE(cd.Total_Long_Distance_Charges, 0)), 0)
    ) * 100), 2) AS ROI,
    MAX(CASE WHEN c.Customer_Status = 'Churned' THEN 1 ELSE 0 END) AS Churn_Rate
FROM customer_master c
LEFT JOIN call_data_record cd ON c.Customer_ID = cd.Customer_ID
LEFT JOIN data_usage_record du ON c.Customer_ID = du.Customer_ID
GROUP BY c.Customer_ID;
