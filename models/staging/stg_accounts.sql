with source as (
    select * from {{ source('raw', 'accounts') }}
),

cleaned as (
    select
        account_number,
        open_date,
        close_date,
        branch_name,
        current_balance
    from source
)

select * from cleaned
