/*
    Model Name : stg_order_items
    Layer      : Staging
    Source     : RAW_POS.ORDER_DETAIL

    Description:
        Extracts order item-level transactional data from the raw order detail table.

    Transformations:
        1. Select required order item-related columns.
        2. Preserve the source records without applying
           business-specific filtering.

    Materialization:
        View (subject to dbt model configuration)
*/
SELECT 
    order_detail_id, 
    order_id, 
    menu_item_id, 
    line_number, 
    quantity, 
    unit_price, 
    price, 
    order_item_discount_amount 
FROM {{ source('tasty_bytes', 'order_detail') }} 
WHERE order_id IN (SELECT order_id FROM {{ ref('stg_orders') }})