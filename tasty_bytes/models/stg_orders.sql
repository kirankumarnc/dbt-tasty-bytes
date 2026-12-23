/*
    Model Name : stg_orders
    Layer      : Staging
    Source     : RAW_POS.ORDER_HEADER

    Description:
        Extracts order-level transactional data from the
        raw order header table.

        Applies a date filter to include orders from
        January 1, 2022 onwards.

    Transformations:
        1. Select required order-related columns.
        2. Filter records based on order timestamp.

    Materialization:
        View (subject to dbt model configuration)
*/
SELECT
    order_id,
    truck_id, 
    location_id, 
    customer_id, 
    order_channel, 
    order_ts, 
    order_currency, 
    order_amount, 
    order_tax_amount, 
    order_discount_amount, 
    order_total
FROM {{source('tasty_bytes', 'order_header')}}
WHERE order_ts >= '2022-01-01'