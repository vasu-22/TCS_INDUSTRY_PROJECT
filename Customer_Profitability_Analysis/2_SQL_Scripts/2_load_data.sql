-- Load CSV files into tables. Update paths to your secure_file_priv or uploads folder.
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE call_data_record;
TRUNCATE TABLE data_usage_record;
TRUNCATE TABLE customer_kpi;
TRUNCATE TABLE customer_master;
TRUNCATE TABLE rules_master;
SET FOREIGN_KEY_CHECKS = 1;

-- Example LOAD DATA paths (adjust path if needed)
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customer_master_indian.csv'
INTO TABLE customer_master
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/call_data_record.csv'
INTO TABLE call_data_record
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/data_usage_record.csv'
INTO TABLE data_usage_record
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/rules_master.csv'
INTO TABLE rules_master
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
