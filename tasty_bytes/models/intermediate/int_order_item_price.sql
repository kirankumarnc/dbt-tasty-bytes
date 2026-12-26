/* 
    Model Name : int_order_item_price
    Layer      : Intermediate
    Source     : stg_order_items, stg_menu

    Description:
        Joins order items with menu information to calculate item-level pricing details.

    Transformations:
        1. Join order items with menu data.
        2. Calculate cost of goods and gross profit for each order item.

    Materialization:
        ephemeral 
*/
SELECT 
    oi.order_detail_id, 
    oi.order_id, 
    oi.menu_item_id, 
    m.menu_item_name, 
    m.item_category, 
    oi.quantity, oi.price, 
    m.cost_of_goods_usd * oi.quantity as cost_of_goods, 
    oi.price - (m.cost_of_goods_usd * oi.quantity) as gross_profit
FROM {{ ref('stg_order_items') }} AS oi
JOIN {{ ref('stg_menu') }} AS m 
    ON i.menu_item_id = m.menu_item_id