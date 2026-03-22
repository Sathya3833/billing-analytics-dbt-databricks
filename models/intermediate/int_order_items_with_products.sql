select
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    oi.quantity,
    p.product_name,
    p.product_category,
    p.unit_price,
    oi.quantity * p.unit_price as line_amount
from {{ ref('stg_order_items') }} oi
left join {{ ref('stg_products') }} p
    on oi.product_id = p.product_id