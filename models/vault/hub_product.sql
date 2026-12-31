{{ config(materialized='incremental', unique_key='product_hk') }}

select
product_hk,
product_id,
current_timestamp() as load_ts,
any_value(record_source) as record_source
from {{ ref('stg_superstore_hashed') }}
{% if is_incremental() %}
where product_hk not in (select product_hk from {{ this }})
{% endif %}
group by product_hk, product_id
