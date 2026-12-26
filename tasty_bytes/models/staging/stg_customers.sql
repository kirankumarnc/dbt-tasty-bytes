/*
    Model Name : stg_customers
    Layer      : Staging
    Source     : RAW_POS.CUSTOMERS

    Description:
        Extracts customer-level data from the raw customer table.    
    Transformations:
        1. Select required customer-related columns.
        2. Filter records based on customer availability.

    Materialization:
        View (subject to dbt model configuration)
*/

SELECT 
    customer_id, 
    first_name, 
    last_name, 
    city, 
    country, 
    gender, 
    favourite_brand, 
    sign_up_date, 
    birthday_date, 
    e_mail as email 
FROM {{ source('tasty_bytes_customer', 'customer_loyalty') }}