with orders as (
    select * from {{ ref('stg_orders') }}
),

items as (
    select * from {{ ref('stg_order_items') }}
),

order_totals as (
    select
        order_id,
        count(order_item_id)   as total_items,
        sum(price)             as total_price,
        sum(freight_value)     as total_freight,
        sum(total_item_value)  as total_order_value
    from items
    group by order_id
),

final as (
    select
        o.order_id,
        o.customer_id,
        o.order_status,
        o.order_purchase_at,
        o.order_delivered_at,
        o.order_estimated_at,
        datediff('day',
            o.order_purchase_at,
            o.order_delivered_at)  as delivery_days,
        ot.total_items,
        ot.total_price,
        ot.total_freight,
        ot.total_order_value
    from orders o
    left join order_totals ot
        on o.order_id = ot.order_id
)

select * from final
