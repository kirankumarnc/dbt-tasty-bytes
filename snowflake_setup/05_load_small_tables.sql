/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description :
    Loads small-volume CSV datasets from the AWS S3 external stage into
    their corresponding Snowflake RAW tables.

Purpose:
    1. Load COUNTRY, FRANCHISE, LOCATION, MENU and TRUCK data into RAW_POS.
    2. Load CUSTOMER_LOYALTY data into RAW_CUSTOMER.
    3. Use the existing external stage S3LOAD to access source CSV files.
    4. Validate the data ingestion through table row counts.

Source:
    AWS S3 - frostbyte_tastybytes

External Stage:
    TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD

Target Tables:
    RAW_POS:
        - COUNTRY
        - FRANCHISE
        - LOCATION
        - MENU
        - TRUCK

    RAW_CUSTOMER:
        - CUSTOMER_LOYALTY


Note:
    COPY INTO loads files from the specified stage locations into the corresponding Snowflake tables.
===============================================================================
*/

-- Step 1: Set the active warehouse
USE WAREHOUSE LOAD_WH;

-- Step 2: Load small-volume datasets into RAW_POS tables
-- Load COUNTRY data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.COUNTRY
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/country/;

-- Load FRANCHISE data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.FRANCHISE
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/franchise/;

-- Load LOCATION data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.LOCATION
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/location/;

-- Load MENU data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.MENU
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/menu/;

-- Load TRUCK data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.TRUCK
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/truck/;

-- Step 3: Load CUSTOMER_LOYALTY data into RAW_CUSTOMER
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER.CUSTOMER_LOYALTY
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_customer/customer_loyalty/;


-- Step 4: Validate the loaded data using row counts
SELECT 'COUNTRY' AS TABLE_NAME, COUNT(*) AS ROW_COUNT
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.COUNTRY
UNION ALL
SELECT 'FRANCHISE', COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.FRANCHISE
UNION ALL
SELECT 'LOCATION', COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.LOCATION
UNION ALL
SELECT 'MENU', COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.MENU
UNION ALL
SELECT 'TRUCK', COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.TRUCK
UNION ALL
SELECT 'CUSTOMER_LOYALTY', COUNT(*)
FROM TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER.CUSTOMER_LOYALTY;
