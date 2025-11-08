import pandas as pd
import random

def main():
    df = pd.read_csv('cleaned_customer_profiles.csv')
    cities = [
        {'City':'Hyderabad','Zip_Code':500001,'Latitude':17.3850,'Longitude':78.4867},
        {'City':'Delhi','Zip_Code':110001,'Latitude':28.6139,'Longitude':77.2090},
        {'City':'Mumbai','Zip_Code':400001,'Latitude':19.0760,'Longitude':72.8777},
        {'City':'Chennai','Zip_Code':600001,'Latitude':13.0827,'Longitude':80.2707},
        {'City':'Bengaluru','Zip_Code':560001,'Latitude':12.9716,'Longitude':77.5946},
        {'City':'Pune','Zip_Code':411001,'Latitude':18.5204,'Longitude':73.8567},
        {'City':'Kolkata','Zip_Code':700001,'Latitude':22.5726,'Longitude':88.3639},
        {'City':'Ahmedabad','Zip_Code':380001,'Latitude':23.0225,'Longitude':72.5714},
        {'City':'Jaipur','Zip_Code':302001,'Latitude':26.9124,'Longitude':75.7873},
        {'City':'Lucknow','Zip_Code':226001,'Latitude':26.8467,'Longitude':80.9462},
        {'City':'Visakhapatnam','Zip_Code':530001,'Latitude':17.6868,'Longitude':83.2185},
        {'City':'Coimbatore','Zip_Code':641001,'Latitude':11.0168,'Longitude':76.9558},
        {'City':'Chandigarh','Zip_Code':160017,'Latitude':30.7333,'Longitude':76.7794},
        {'City':'Indore','Zip_Code':452001,'Latitude':22.7196,'Longitude':75.8577},
        {'City':'Nagpur','Zip_Code':440001,'Latitude':21.1458,'Longitude':79.0882}
    ]
    sel = [random.choice(cities) for _ in range(len(df))]
    df['City'] = [s['City'] for s in sel]
    df['Zip Code'] = [s['Zip_Code'] for s in sel]
    df['Latitude'] = [s['Latitude'] for s in sel]
    df['Longitude'] = [s['Longitude'] for s in sel]
    df.to_csv('customer_master_indian.csv', index=False)
    print('customer_master_indian.csv created.')

if __name__=='__main__':
    main()
