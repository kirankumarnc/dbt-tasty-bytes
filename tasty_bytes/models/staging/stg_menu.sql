/*
    Model Name : stg_menu
    Layer      : Staging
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
    cost_of_goods_usd, 
    sale_price_usd 
FROM {{ source('tasty_bytes', 'menu') }}