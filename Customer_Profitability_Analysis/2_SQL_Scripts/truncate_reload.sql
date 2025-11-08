-- Truncate all dependent tables safely (use with caution)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE call_data_record;
TRUNCATE TABLE data_usage_record;
TRUNCATE TABLE customer_kpi;
TRUNCATE TABLE customer_master;
TRUNCATE TABLE rules_master;
SET FOREIGN_KEY_CHECKS = 1;
