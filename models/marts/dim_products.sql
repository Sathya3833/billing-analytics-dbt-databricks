select
    product_id,
    product_name,
    product_category,
    unit_price,
    {{ dbt_utils.generate_surrogate_key(['product_id']) }} as product_key
from {{ ref('stg_products') }}