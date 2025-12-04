with source as (
    select * from {{ source('raw', 'customers') }}
),

cleaned as (
    select
        customer_id,
        first_name || ' ' || last_name as full_name,
        income_level,
        last_updated
    from source
)

select * from cleaned
