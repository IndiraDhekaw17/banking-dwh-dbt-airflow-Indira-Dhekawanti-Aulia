select
    row_number() over(order by transaction_id) as transaction_key,
    t.* 
from {{ ref('stg_transactions') }} t
