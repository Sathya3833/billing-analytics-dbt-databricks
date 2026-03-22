select
    customer_id,
    customer_name,
    email,
    country,
    customer_status,
    signup_date,
    {{ dbt_utils.generate_surrogate_key(['customer_id']) }} as customer_key
from {{ ref('stg_customers') }}