with source as (
    select * from {{ source('raw', 'transactions') }}
),

cleaned as (
    select
        transaction_id,
        account_id,
        merchant_name,
        transaction_date,
        transaction_time
    from source
)

select * from cleaned
