with source as (
    select * from {{ ref('olist_orders_dataset') }}
),

staged as (
    select
        order_id,
        customer_id,
        order_status,
        cast(order_purchase_timestamp as timestamp)      as order_purchase_at,
        cast(order_delivered_customer_date as timestamp) as order_delivered_at,
        cast(order_estimated_delivery_date as timestamp) as order_estimated_at
    from source
    where order_id is not null
)

select * from staged
