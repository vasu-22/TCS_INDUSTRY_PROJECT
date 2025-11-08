
import pandas as pd
from sqlalchemy import create_engine
import urllib.parse

user = 'root'
password = 'yourpassword'  # replace with actual password
host = 'localhost'
database = 'tele_com'

def main():
    engine = create_engine(f"mysql+pymysql://{user}:{urllib.parse.quote_plus(password)}@{host}/{database}")
    mapping = {
        'customer_master': 'customer_master_indian.csv',
        'call_data_record': 'call_data_record.csv',
        'data_usage_record': 'data_usage_record.csv',
        'rules_master': 'rules_master.csv'
    }
    for table, file in mapping.items():
        df = pd.read_csv(file)
        df.to_sql(table, con=engine, if_exists='append', index=False)
        print(f'Loaded {file} into {table}')

if __name__=='__main__':
    main()
