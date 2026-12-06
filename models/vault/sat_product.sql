{{ config(materialized='table') }}

select distinct
    product_hk,
    product_hashdiff,
    product_name,
    category,
    sub_category,
    current_timestamp() as load_ts,
    record_source
from {{ ref('stg_superstore_hashed') }}
