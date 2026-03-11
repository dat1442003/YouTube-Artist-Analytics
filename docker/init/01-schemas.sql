-- Create schemas for dbt (bronze / silver / gold)
-- dbt will create these if they don't exist; this just pre-creates them
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
