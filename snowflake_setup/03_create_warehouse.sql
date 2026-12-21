/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description : Creates a dedicated Snowflake Virtual Warehouse for initial
              data ingestion and sets the active warehouse and schema.

Purpose:
    1. Create a LARGE virtual warehouse named LOAD_WH.
    2. Configure automatic suspension after 60 seconds of inactivity.
    3. Enable automatic warehouse resumption.
    4. Set LOAD_WH as the active warehouse.
    5. Set RAW_POS as the active schema for subsequent table creation.

Cost Consideration:
    - The warehouse is intended for initial data loading.
    - AUTO_SUSPEND helps reduce unnecessary compute costs.
    - The warehouse will be dropped after ingestion is completed.
===============================================================================
*/

-- Step 1: Create a dedicated warehouse for data loading
CREATE WAREHOUSE IF NOT EXISTS LOAD_WH WITH
    WAREHOUSE_SIZE = 'LARGE'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE;

-- Step 2: Set the warehouse as the active compute resource
USE WAREHOUSE LOAD_WH;

-- Step 3: Set the target schema for subsequent table creation
USE SCHEMA TASTY_BYTES_SAMPLE_DATA.RAW_POS;

-- Step 4: Verify the active warehouse and schema
SELECT
    CURRENT_WAREHOUSE() AS ACTIVE_WAREHOUSE,
    CURRENT_DATABASE()  AS ACTIVE_DATABASE,
    CURRENT_SCHEMA()    AS ACTIVE_SCHEMA;
