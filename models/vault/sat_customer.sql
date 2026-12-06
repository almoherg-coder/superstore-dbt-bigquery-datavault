{{ config(materialized='table') }}

select distinct
    customer_hk,
    customer_hashdiff,
    customer_name,
    segment,
    current_timestamp() as load_ts,
    record_source
from {{ ref('stg_superstore_hashed') }}
