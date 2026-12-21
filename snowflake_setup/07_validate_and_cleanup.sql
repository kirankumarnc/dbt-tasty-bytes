/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description :
    Performs final row-count validation of all RAW tables after data
    ingestion and removes the temporary LOAD_WH virtual warehouse.

Purpose:
    1. Validate the data loaded into all seven RAW_POS tables.
    2. Validate the data loaded into the RAW_CUSTOMER table.
    3. Review the row counts to confirm successful ingestion.
    4. Suspend the LOAD_WH virtual warehouse.
    5. Drop the temporary warehouse to avoid unnecessary compute costs.

Tables Validated:
    RAW_POS:
        - COUNTRY
        - FRANCHISE
        - LOCATION
        - MENU
        - TRUCK
        - ORDER_HEADER
        - ORDER_DETAIL

    RAW_CUSTOMER:
        - CUSTOMER_LOYALTY

Cost Consideration:
    - The warehouse is suspended before being dropped.
    - Dropping the warehouse removes the compute resource.
    - Loaded table data remains stored in Snowflake.
===============================================================================
*/


-- Step 1: Set the active database and schema
USE DATABASE TASTY_BYTES_SAMPLE_DATA;
USE SCHEMA RAW_POS;


-- Step 2: Validate row counts across all eight RAW tables
SELECT
    'COUNTRY' AS TABLE_NAME,
    COUNT(*) AS ROW_COUNT
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.COUNTRY
UNION ALL
SELECT
    'FRANCHISE',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.FRANCHISE
UNION ALL
SELECT
    'LOCATION',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.LOCATION
UNION ALL
SELECT
    'MENU',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.MENU
UNION ALL
SELECT
    'TRUCK',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.TRUCK
UNION ALL
SELECT
    'ORDER_HEADER',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_HEADER
UNION ALL
SELECT
    'ORDER_DETAIL',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_DETAIL
UNION ALL
SELECT
    'CUSTOMER_LOYALTY',
    COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER.CUSTOMER_LOYALTY;

-- Step 3: Suspend the temporary loading warehouse
ALTER WAREHOUSE LOAD_WH SUSPEND;

-- Step 4: Drop the temporary loading warehouse
DROP WAREHOUSE IF EXISTS LOAD_WH;

-- Step 5: Verify warehouse removal
SHOW WAREHOUSES LIKE 'LOAD_WH';