/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description :
    Loads large-volume transactional datasets from the AWS S3 external stage
    into the corresponding Snowflake RAW_POS tables.

Purpose:
    1. Load ORDER_HEADER data into the RAW_POS schema.
    2. Load ORDER_DETAIL data into the RAW_POS schema.
    3. Use the existing S3LOAD external stage to access source CSV files.
    4. Validate the ingestion by checking the loaded row counts.

Source:
    AWS S3 - frostbyte_tastybytes

External Stage:
    TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD

Target Tables:
    - RAW_POS.ORDER_HEADER
    - RAW_POS.ORDER_DETAIL

Performance Consideration:
    - These tables contain larger transactional datasets.
    - A LARGE warehouse is configured for the initial ingestion workload.
    - Actual loading duration depends on file size, file count and workload.

Note:
    COPY INTO loads staged files into the corresponding Snowflake tables.
===============================================================================
*/

-- Step 1: Set the active warehouse
USE WAREHOUSE LOAD_WH;


-- Step 2: Load ORDER_HEADER transactional data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_HEADER
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/order_header/;


-- Step 3: Load ORDER_DETAIL transactional data
COPY INTO TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_DETAIL
FROM @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD/raw_pos/order_detail/;

-- Step 4: Validate the loaded data using row counts
SELECT
    'ORDER_HEADER' AS TABLE_NAME,
    COUNT(*) AS ROW_COUNT
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_HEADER
UNION ALL
SELECT
    'ORDER_DETAIL' AS TABLE_NAME,
    COUNT(*) AS ROW_COUNT
FROM TASTY_BYTES_SAMPLE_DATA.RAW_POS.ORDER_DETAIL;