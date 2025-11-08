
# 📊 Telecom Customer Profitability Analysis — End-to-End Project

## ✅ Overview
This project identifies **profitable and high-value telecom customers** using data engineering, transformation, KPI modeling, and Power BI dashboards.

The goal is to:
- Improve customer retention
- Reduce churn
- Identify revenue-generating customer segments

📂 Project Structure

Customer_Profitability_Analysis/
│
├── 1_Data_Preparation/
│     ├── cleaned_customer_profiles.csv
│     ├── cleaned_call_data_record.csv
│     ├── cleaned_data_usage_record.csv
│     └── rules_master.csv
│
├── 2_ETL_and_KPI_Calculation/
│     ├── data_cleaning.py
│     ├── mysql_etl.sql
│     ├── scoring_kpi_calculation.sql
│     └── customer_kpi_output.csv
│
├── 3_Testing_And_Validation/
│     ├── Test_Case_Template.xlsx
│     ├── Test_Scenario_Template.xlsx
│     └── Test_Results.pdf
│
├── 4_PowerBI_Dashboard/
│     └── Profitability_Analysis.pbix
│
└── README.md


🚀 Key Deliverables
| Deliverable | Description |
|------------|-------------|
| Data Cleaning (Python) | Removes missing values, duplicates, and formats city/geolocation |
| Data Mart Design | Customer Master, Call Record, Data Usage, Rules Master |
| KPI Calculation (SQL) | Profitability Score, ROI, CLV, Churn |
| Dashboard (Power BI) | Profitability Insights + Churn Analysis |
| Testing | Test cases + scenarios + validated results |



🧠 KPIs Calculated

| KPI | Meaning |
|------|---------|
| **Profitability Score** | Revenue contribution per customer |
| **CLV (Customer Lifetime Value)** | Expected revenue customer brings |
| **ROI (Return on Investment)** | Profit made vs. campaign cost |
| **Churn Rate** | % of customers leaving service |



🛠️ Tools Used

| Category | Tool |
|----------|------|
| Data Cleaning | Python, pandas |
| Database + ETL | MySQL, SQL |
| Dashboard | Power BI |
| Testing | Excel + pdf reporting |



✅ How to Run the Project

1️⃣ Import Clean CSVs to MySQL
Run:
sql
SOURCE mysql_etl.sql;


 2️⃣ Run KPI calculation SQL
sql
SOURCE scoring_kpi_calculation.sql;


3️⃣ Open Power BI and connect to MySQL
- Load `customer_kpi` table
- Visualizations will auto-refresh

---

🧪 Testing

Testing validated:
- Data loading
- KPI correctness
- Dashboard interaction
- Filtering, segmentation, drilldown

Documented in:
📄 `Testing_And_Validation/Test_Results.pdf`

---

📈 Dashboards Produced
- Customer Profitability Overview
- Churn Rate by Segment
- City-Level Profitability vs ROI
- CLV Contribution

---

## 👨‍🎓 Author
D VASU
B.Tech CSE — AI & ML

---

## ⭐ If using for interview / resume
> “Implemented telecom profitability analytics using SQL, Python ETL, data warehousing concepts and built an interactive Power BI dashboard.”

---

### ✅ Project Status: Completed
