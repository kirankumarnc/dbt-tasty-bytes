/*
    Model Name : fct_orders
    Layer      : Fact
    Source     : RAW_POS.ORDER_HEADER

    Description:
        Extracts order-level transactional data from the
        raw order header and order detail tables.

    Transformations:
        1. Retrieve order-level information from stg_orders.
        2. Aggregate order item details by order_id.
        3. Calculate the number of order items.
        4. Calculate the total quantity of items per order.
        5. Join aggregated item information with order data.

    Materialization:
        Incremental table using order_id as the unique key.
        Uses dbt-snowflake's default MERGE strategy.
*/
{{config(
    materialized = 'incremental',
    unique_key = 'order_id'
)}}
WITH orders AS (
    SELECT 
        *
    FROM {{ ref('stg_orders') }}
    {% if is_incremental() %}
    WHERE order_ts > (SELECT max(order_ts) FROM {{ this }})
    {% endif%}
),

items AS (
    SELECT
        order_id,
        COUNT(*) AS item_count,
        SUM(quantity) AS total_quantity
    FROM {{ ref('stg_order_items') }}
    GROUP BY order_id
)

SELECT 
    o.order_id, 
    o.order_ts, 
    o.customer_id, 
    o.truck_id, 
    o.order_channel, 
    o.order_total, 
    i.item_count, 
    i.total_quantity
FROM orders AS o
LEFT JOIN items AS i
    ON o.order_id = i.order_id