-- Create Database and tables for Customer Profitability Analysis
CREATE DATABASE IF NOT EXISTS tele_com;
USE tele_com;

DROP TABLE IF EXISTS customer_kpi;
DROP TABLE IF EXISTS rules_master;
DROP TABLE IF EXISTS data_usage_record;
DROP TABLE IF EXISTS call_data_record;
DROP TABLE IF EXISTS customer_master;

CREATE TABLE customer_master (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Gender VARCHAR(10),
    Age INT,
    Married VARCHAR(10),
    Number_of_Dependents INT,
    City VARCHAR(100),
    Zip_Code VARCHAR(10),
    Latitude DECIMAL(10,6),
    Longitude DECIMAL(10,6),
    Number_of_Referrals INT,
    Tenure_in_Months INT,
    Offer VARCHAR(50),
    Contract VARCHAR(50),
    Customer_Status VARCHAR(50),
    Churn_Category VARCHAR(100),
    Churn_Reason VARCHAR(255)
);

CREATE TABLE call_data_record (
    Customer_ID VARCHAR(50),
    Phone_Service VARCHAR(50),
    Multiple_Lines VARCHAR(50),
    Avg_Monthly_Long_Distance_Charges DECIMAL(10,2),
    Total_Long_Distance_Charges DECIMAL(10,2),
    Tenure_in_Months INT,
    Total_Calls INT,
    Avg_Call_Duration_Min DECIMAL(5,2),
    Call_Revenue DECIMAL(15,2),
    FOREIGN KEY (Customer_ID) REFERENCES customer_master(Customer_ID)
);

CREATE TABLE data_usage_record (
    Customer_ID VARCHAR(50),
    Internet_Service VARCHAR(50),
    Internet_Type VARCHAR(50),
    Avg_Monthly_GB_Download DECIMAL(10,2),
    Online_Security VARCHAR(10),
    Online_Backup VARCHAR(10),
    Device_Protection_Plan VARCHAR(10),
    Premium_Tech_Support VARCHAR(10),
    Streaming_TV VARCHAR(10),
    Streaming_Movies VARCHAR(10),
    Streaming_Music VARCHAR(10),
    Unlimited_Data VARCHAR(10),
    Monthly_Charge DECIMAL(15,2),
    Total_Charges DECIMAL(15,2),
    Total_Extra_Data_Charges DECIMAL(15,2),
    Tenure_in_Months INT,
    Total_Data_Used_MB DECIMAL(18,2),
    Data_Revenue DECIMAL(18,2),
    FOREIGN KEY (Customer_ID) REFERENCES customer_master(Customer_ID)
);

CREATE TABLE rules_master (
    Rule_ID VARCHAR(10) PRIMARY KEY,
    Category VARCHAR(50),
    Criteria VARCHAR(255),
    Weightage INT,
    Start_Date DATE,
    End_Date DATE
);

CREATE TABLE customer_kpi (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Profitability_Score DECIMAL(10,2),
    CLV DECIMAL(15,2),
    ROI DECIMAL(10,2),
    Churn_Rate DECIMAL(5,2),
    Last_Updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Customer_ID) REFERENCES customer_master(Customer_ID)
);
