/*
===============================================================================
Project     : Tasty Bytes - dbt Analytics Engineering Project
Description :
    Creates the raw data tables in the RAW_POS and RAW_CUSTOMER schemas
    within the TASTY_BYTES_SAMPLE_DATA database.

Purpose:
    1. Set LOAD_WH as the active virtual warehouse.
    2. Set RAW_POS as the default schema for table creation.
    3. Create seven Point of Sale (POS) raw tables.
    4. Create the CUSTOMER_LOYALTY table in the RAW_CUSTOMER schema.
    5. Define the column names and data types required for source data
       ingestion from AWS S3.

Tables Created:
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

Note:
    CREATE OR REPLACE TABLE replaces an existing table and its data.
    Use caution when rerunning this script after data has been loaded.
===============================================================================
*/

-- Step 1: Set the active warehouse and default schema
USE WAREHOUSE LOAD_WH;

USE SCHEMA TASTY_BYTES_SAMPLE_DATA.RAW_POS;

--Step 2: create the tables inside the RAW_POS. 
--Create the COUNTRY table inside the raw_pos.
CREATE OR REPLACE TABLE COUNTRY (
  country_id NUMBER(18,0), 
  country VARCHAR, 
  iso_currency VARCHAR(3), 
  iso_country VARCHAR(2),
  city_id NUMBER(19,0), 
  city VARCHAR, 
  city_population VARCHAR
);

--Create the FRANCHISE table inside the raw_pos.
CREATE OR REPLACE TABLE FRANCHISE (
  franchise_id NUMBER(38,0), 
  first_name VARCHAR, 
  last_name VARCHAR, 
  city VARCHAR,
  country VARCHAR, 
  e_mail VARCHAR, 
  phone_number VARCHAR
);

--Create the LOCATION table inside the raw_pos.
CREATE OR REPLACE TABLE LOCATION (
  location_id NUMBER(19,0), 
  placekey VARCHAR, 
  location VARCHAR, 
  city VARCHAR,
  region VARCHAR, 
  iso_country_code VARCHAR, 
  country VARCHAR
);

--Create the MENU table inside the raw_pos.
CREATE OR REPLACE TABLE MENU (
  menu_id NUMBER(19,0), 
  menu_type_id NUMBER(38,0), 
  menu_type VARCHAR, 
  truck_brand_name VARCHAR,
  menu_item_id NUMBER(38,0), 
  menu_item_name VARCHAR, 
  item_category VARCHAR, 
  item_subcategory VARCHAR,
  cost_of_goods_usd NUMBER(38,4), 
  sale_price_usd NUMBER(38,4), 
  menu_item_health_metrics_obj VARIANT
);

--Create the TRUCK table inside the raw_pos.
CREATE OR REPLACE TABLE TRUCK (
  truck_id NUMBER(38,0), 
  menu_type_id NUMBER(38,0), 
  primary_city VARCHAR, region VARCHAR,
  iso_region VARCHAR, 
  country VARCHAR, 
  iso_country_code VARCHAR, 
  franchise_flag NUMBER(38,0),
  year NUMBER(38,0), 
  make VARCHAR, 
  model VARCHAR, 
  ev_flag NUMBER(38,0), 
  franchise_id NUMBER(38,0),
  truck_opening_date DATE
);

--Create the ORDER_HEADER table inside the raw_pos.
CREATE OR REPLACE TABLE ORDER_HEADER (
  order_id NUMBER(38,0), 
  truck_id NUMBER(38,0), 
  location_id FLOAT, 
  customer_id NUMBER(38,0),
  discount_id VARCHAR, 
  shift_id NUMBER(38,0), 
  shift_start_time TIME, 
  shift_end_time TIME,
  order_channel VARCHAR, 
  order_ts TIMESTAMP_NTZ, 
  served_ts VARCHAR, 
  order_currency VARCHAR(3),
  order_amount NUMBER(38,4), 
  order_tax_amount VARCHAR, 
  order_discount_amount VARCHAR,
  order_total NUMBER(38,4)
);

--Create the ORDER_DETAIL table inside the raw_pos.
CREATE OR REPLACE TABLE ORDER_DETAIL (
  order_detail_id NUMBER(38,0), 
  order_id NUMBER(38,0), 
  menu_item_id NUMBER(38,0),
  discount_id VARCHAR, 
  line_number NUMBER(38,0), 
  quantity NUMBER(5,0), 
  unit_price NUMBER(38,4),
  price NUMBER(38,4), 
  order_item_discount_amount VARCHAR
);

--Step 3: create the tables inside the RAW_CUSTOMER. 
--Create the CUSTOMER_LOYALTY table inside the raw_customer.
CREATE OR REPLACE TABLE TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER.CUSTOMER_LOYALTY (
  customer_id NUMBER(38,0), 
  first_name VARCHAR, 
  last_name VARCHAR, 
  city VARCHAR, 
  country VARCHAR,
  postal_code VARCHAR, 
  preferred_language VARCHAR, 
  gender VARCHAR, 
  favourite_brand VARCHAR,
  marital_status VARCHAR, 
  children_count VARCHAR, 
  sign_up_date DATE, 
  birthday_date DATE,
  e_mail VARCHAR, 
  phone_number VARCHAR
);

-- Step 4: Verify table creation
SHOW TABLES IN SCHEMA TASTY_BYTES_SAMPLE_DATA.RAW_POS;
SHOW TABLES IN SCHEMA TASTY_BYTES_SAMPLE_DATA.RAW_CUSTOMER;