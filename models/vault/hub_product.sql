{{ config(materialized='table') }}

select
    product_hk,
    product_id,
    current_timestamp() as load_ts,
    any_value(record_source) as record_source
from {{ ref('stg_superstore_hashed') }}
group by product_hk, product_id
