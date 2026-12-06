{{ config(materialized='table') }}

select
    order_line_hk,
    customer_hk,
    product_hk,
    order_id,
    row_id,
    current_timestamp() as load_ts,
    record_source
from {{ ref('stg_superstore_hashed') }}
