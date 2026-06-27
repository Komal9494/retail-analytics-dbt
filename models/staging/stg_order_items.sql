with source as (
    select * from {{ ref('olist_order_items_dataset') }}
),

staged as (
    select
        order_id,
        order_item_id,
        product_id,
        seller_id,
        cast(price as decimal(10,2))         as price,
        cast(freight_value as decimal(10,2)) as freight_value,
        price + freight_value                as total_item_value
    from source
    where order_id is not null
)

select * from staged
