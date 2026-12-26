/*
    Model Name : stg_location
    Layer      : Staging
    Source     : RAW_POS.LOCATION

    Description:
        Extracts location-level data from the raw location table.    
    Transformations:
        1. Select required location-related columns.
        2. Filter records based on location availability.

    Materialization:
        View (subject to dbt model configuration)
*/

SELECT
    location_id, 
    location, 
    city, 
    region, 
    country 
FROM {{ source('tasty_bytes', 'location') }}