{{ config(materialized='incremental', unique_key='order_line_hk') }}

select
    order_line_hk,
    customer_hk,
    product_hk,
    order_id,
    row_id,
    current_timestamp() as load_ts,
    record_source
from {{ ref('stg_superstore_hashed') }}
{% if is_incremental() %}
where order_line_hk not in (select order_line_hk from {{ this }})
{% endif %}