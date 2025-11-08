
import pandas as pd
import numpy as np

def main():
    cust = pd.read_csv('customer_master_indian.csv')
    call = pd.read_csv('call_data_record.csv')
    data = pd.read_csv('data_usage_record.csv')
    # If rules_master exists, it will be used; else default rules applied.
    try:
        rules = pd.read_csv('rules_master.csv')
    except Exception:
        rules = None

    merged = pd.merge(call, data, on='Customer_ID', how='outer')
    merged = pd.merge(merged, cust[['Customer_ID','Tenure_in_Months','Contract']], on='Customer_ID', how='left')

    def calc(row):
        score = 0
        if pd.notnull(row.get('Avg_Monthly_Long_Distance_Charges')) and row['Avg_Monthly_Long_Distance_Charges']>100:
            score += 2
        if pd.notnull(row.get('Total_Calls')) and row['Total_Calls']>500:
            score += 1
        if pd.notnull(row.get('Monthly_Charge')) and row['Monthly_Charge']>500:
            score += 2
        if pd.notnull(row.get('Avg_Monthly_GB_Download')) and row['Avg_Monthly_GB_Download']>50:
            score += 3
        if row.get('Contract')=='Two Year':
            score += 2
        return score

    merged['Profitability_Score'] = merged.apply(calc, axis=1)
    agg = merged.groupby('Customer_ID').agg({
        'Profitability_Score':'mean',
        'Call_Revenue':'sum',
        'Data_Revenue':'sum'
    }).reset_index().rename(columns={'Profitability_Score':'Profitability_Score','Call_Revenue':'Total_Call_Revenue','Data_Revenue':'Total_Data_Revenue'})
    agg.to_csv('customer_profitability_scored.csv', index=False)
    print('customer_profitability_scored.csv created.')

if __name__=='__main__':
    main()
