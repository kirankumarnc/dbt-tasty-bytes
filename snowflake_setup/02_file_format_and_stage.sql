/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description : Creates a CSV file format and an external stage in Snowflake
              to access the Tasty Bytes sample dataset stored in AWS S3.

Purpose:
    1. Define how Snowflake should interpret CSV files.
    2. Create an external stage pointing to the Tasty Bytes S3 location.
    3. Associate the CSV file format with the external stage.

===============================================================================
*/


-- Step 1: Create CSV file format
-- Defines the file format Snowflake uses when reading CSV files.

CREATE OR REPLACE FILE FORMAT TASTY_BYTES_SAMPLE_DATA.PUBLIC.CSV_FF TYPE = 'CSV';

-- Step 2: Create external stage
-- Connects Snowflake to the public AWS S3 location containing Tasty Bytes data.
-- The CSV file format is associated with this stage.

CREATE OR REPLACE STAGE TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD
    URL = 's3://sfquickstarts/frostbyte_tastybytes/'
    FILE_FORMAT = TASTY_BYTES_SAMPLE_DATA.PUBLIC.CSV_FF;

-- Step 3: Verify the stage configuration
DESC STAGE TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD;

-- Step 4: List files available in the external stage
LIST @TASTY_BYTES_SAMPLE_DATA.PUBLIC.S3LOAD;