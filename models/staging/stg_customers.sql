select
    cast(customer_id as int) as customer_id,
    customer_name,
    lower(email) as email,
    country,
    customer_status,
    cast(signup_date as date) as signup_date
from {{ ref('raw_customers') }}