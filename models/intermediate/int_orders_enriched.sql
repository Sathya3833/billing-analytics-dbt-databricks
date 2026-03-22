select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    c.country as customer_country,
    sum(i.line_amount) as order_total_amount,
    sum(i.quantity) as total_quantity,
    count(i.order_item_id) as line_count
from {{ ref('stg_orders') }} o
left join {{ ref('stg_customers') }} c
    on o.customer_id = c.customer_id
left join {{ ref('int_order_items_with_products') }} i
    on o.order_id = i.order_id
group by 1, 2, 3, 4, 5