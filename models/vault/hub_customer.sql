{{ config(materialized='table') }}

select
    customer_hk,
    customer_id,
    current_timestamp() as load_ts,
    any_value(record_source) as record_source
from {{ ref('stg_superstore_hashed') }}
group by customer_hk, customer_id
