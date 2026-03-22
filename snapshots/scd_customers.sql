{% snapshot scd_customers %}

{{
    config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=['customer_name', 'email', 'country', 'customer_status']
    )
 }}

 select * from {{ ref('stg_customers') }}

{% endsnapshot %}