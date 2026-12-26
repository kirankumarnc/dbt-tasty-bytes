/*
    Model Name : dim_menu
    Layer      : Marts
    Source     : RAW_POS.MENU

    Description:
        Extracts menu-level data from the raw menu table.    
    Transformations:
        1. Select required menu-related columns.
        2. Filter records based on menu availability.

    Materialization:
        View (subject to dbt model configuration)
*/
SELECT 
    menu_item_id, 
    menu_item_name, 
    menu_type, 
    truck_brand_name, 
    item_category, 
    item_subcategory, 
    sale_price_usd 
FROM {{ ref('stg_menu') }}