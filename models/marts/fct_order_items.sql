select
    order_item_id,
    order_id,
    product_id,
    quantity,
    product_name,
    product_category,
    unit_price,
    line_amount,
    {{ dbt_utils.generate_surrogate_key(['order_item_id']) }} as order_item_key
from {{ ref('int_order_items_with_products') }}