/*
    Model Name : stg_trucks
    Layer      : Staging
    Source     : RAW_POS.TRUCKS

    Description:
        Extracts truck-level data from the raw truck table.    
    Transformations:
        1. Select required truck-related columns.
        2. Filter records based on truck availability.

    Materialization:
        View (subject to dbt model configuration)
*/

SELECT 
    truck_id, 
    menu_type_id, 
    primary_city, 
    region, 
    country, 
    franchise_flag, 
    ev_flag, 
    truck_opening_date 
FROM {{ source('tasty_bytes', 'truck') }}