
/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description :
    Configures a dedicated Snowflake security role, virtual warehouse,
    target database and user account for dbt development and execution.

Purpose:
    1. Create a dedicated DBT_ROLE for dbt operations.
    2. Create a small virtual warehouse DBT_WH for dbt transformations.
    3. Create TASTY_DBT as the target database for dbt models.
    4. Grant the required permissions to DBT_ROLE.
    5. Provide read-only access to the source database.
    6. Create a dedicated Snowflake user DBT_USER.
    7. Grant DBT_ROLE to DBT_USER and the current developer.
    8. Validate role permissions using a smoke test.

Security Design:
    - DBT_ROLE follows the principle of least privilege.
    - DBT_ROLE can read source data from TASTY_BYTES_SAMPLE_DATA.
    - DBT_ROLE can create schemas and objects in TASTY_DBT.
    - DBT_WH is dedicated to dbt transformation workloads.

Note:
    - Replace the password placeholder with a secure password.
===============================================================================
*/


-- Step 1: Create a dedicated role for dbt
USE ROLE ACCOUNTADMIN;

CREATE ROLE IF NOT EXISTS DBT_ROLE;
SHOW ROLES LIKE 'DBT_ROLE';

-- Step 2: Create a dedicated warehouse for dbt
CREATE WAREHOUSE IF NOT EXISTS DBT_WH WITH
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE;

-- Step 3: Create the target database for dbt models
CREATE DATABASE IF NOT EXISTS TASTY_DBT;

-- Step 4: Grant permissions on the dbt warehouse and target database
-- Allow DBT_ROLE to use the dbt warehouse
GRANT USAGE ON WAREHOUSE DBT_WH
TO ROLE DBT_ROLE;

-- Allow DBT_ROLE to access the target database
GRANT USAGE ON DATABASE TASTY_DBT
TO ROLE DBT_ROLE;

-- Allow DBT_ROLE to create schemas inside the target database
GRANT CREATE SCHEMA ON DATABASE TASTY_DBT
TO ROLE DBT_ROLE;

-- Step 5: Grant read-only access to the source database
-- Allow access to the source database
GRANT USAGE ON DATABASE TASTY_BYTES_SAMPLE_DATA
TO ROLE DBT_ROLE;

-- Allow access to existing schemas
GRANT USAGE ON ALL SCHEMAS IN DATABASE TASTY_BYTES_SAMPLE_DATA
TO ROLE DBT_ROLE;

-- Allow SELECT on existing tables
GRANT SELECT ON ALL TABLES IN DATABASE TASTY_BYTES_SAMPLE_DATA
TO ROLE DBT_ROLE;

-- Allow access to schemas created in the future
GRANT USAGE ON FUTURE SCHEMAS IN DATABASE TASTY_BYTES_SAMPLE_DATA
TO ROLE DBT_ROLE;

-- Allow SELECT on tables created in the future
GRANT SELECT ON FUTURE TABLES IN DATABASE TASTY_BYTES_SAMPLE_DATA
TO ROLE DBT_ROLE;


-- Step 6: Create a dedicated Snowflake user for dbt
-- Replace the password placeholder with a secure password.
-- Do not store real credentials in the GitHub repository.

CREATE USER IF NOT EXISTS DBT_USER
    PASSWORD = '<SET_SECURE_PASSWORD_SEPARATELY>'
    DEFAULT_ROLE = DBT_ROLE
    DEFAULT_WAREHOUSE = DBT_WH
    MUST_CHANGE_PASSWORD = FALSE;

-- Assign the dbt role to the dedicated user
GRANT ROLE DBT_ROLE TO USER DBT_USER;

-- Step 7: Grant DBT_ROLE to the current developer
-- Identify the current Snowflake username
SELECT CURRENT_USER();

-- Replace the username below with the exact result from CURRENT_USER()
-- Example: GRANT ROLE DBT_ROLE TO USER YOUR_SNOWFLAKE_USERNAME;

GRANT ROLE DBT_ROLE TO USER KIRANKUMARNC;

-- Step 8: Switch to DBT_ROLE and validate permissions
USE ROLE DBT_ROLE;
USE WAREHOUSE DBT_WH;

-- Verify read access to the source database
SELECT COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.MENU;

-- Step 9: Smoke test - verify schema creation permissions
CREATE SCHEMA TASTY_DBT.SMOKE_TEST;

-- Remove the temporary schema after successful validation
DROP SCHEMA TASTY_DBT.SMOKE_TEST;

-- Step 10: Verify the active role and warehouse
SELECT
    CURRENT_USER() AS CURRENT_USER,
    CURRENT_ROLE() AS CURRENT_ROLE,
    CURRENT_WAREHOUSE() AS CURRENT_WAREHOUSE,
    CURRENT_DATABASE() AS CURRENT_DATABASE,
    CURRENT_SCHEMA() AS CURRENT_SCHEMA;