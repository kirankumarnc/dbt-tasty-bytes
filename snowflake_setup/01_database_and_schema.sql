/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description : Creates the Snowflake database and raw data schemas required
              for the Tasty Bytes sample dataset.

Purpose:
    1. Set the execution role to ACCOUNTADMIN.
    2. Create the TASTY_BYTES_SAMPLE_DATA database.
    3. Create RAW_POS schema to store Point of Sale operational data.
    4. Create RAW_CUSTOMER schema to store customer loyalty data.

===============================================================================
*/

-- Step 1: Set the execution role
USE ROLE ACCOUNTADMIN;

-- Step 2: Create the Tasty Bytes database
CREATE DATABASE IF NOT EXISTS TASTY_BYTES_SAMPLE_DATA;

-- Step 3: Create RAW_POS schema
-- Stores operational data such as orders, menus, trucks and locations.
CREATE SCHEMA IF NOT EXISTS TASTY_BYTES_SAMPLE_DATA.RAW_POS;

-- Step 4: Create RAW_CUSTOMER schema
-- Stores customer-related information such as loyalty details.
CREATE SCHEMA IF NOT EXISTS TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER;

-- Step 5: Verify database and schema creation
SHOW SCHEMAS IN DATABASE TASTY_BYTES_SAMPLE_DATA;