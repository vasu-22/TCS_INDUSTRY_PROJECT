
import pandas as pd
import numpy as np

def main():
    df = pd.read_csv('Cleaned_Data.csv')  # replace with your raw file name
    # Normalize column names
    df.columns = df.columns.str.strip().str.replace(' ', '_')
    # Drop duplicates
    df.drop_duplicates(inplace=True)
    # Fill missing values: categorical -> mode, numeric -> median
    for col in df.columns:
        if df[col].dtype == 'O':
            df[col].fillna(df[col].mode()[0] if not df[col].mode().empty else '', inplace=True)
        else:
            df[col].fillna(df[col].median(), inplace=True)
    # Convert common numeric columns
    num_cols = ['Monthly_Charge','Total_Charges','Total_Refunds','Total_Extra_Data_Charges','Total_Long_Distance_Charges','Total_Revenue']
    for c in num_cols:
        if c in df.columns:
            df[c] = pd.to_numeric(df[c], errors='coerce').fillna(0)
    df.to_csv('cleaned_customer_profiles.csv', index=False)
    print('Cleaned data saved to cleaned_customer_profiles.csv')

if __name__=='__main__':
    main()
