{{ config(materialized='incremental', unique_key='customer_hk') }}

select
    customer_hk,
    customer_id,
    current_timestamp() as load_ts,
    any_value(record_source) as record_source
from {{ ref('stg_superstore_hashed') }}
{% if is_incremental() %}
where customer_hk not in (select customer_hk from {{ this }})
{% endif %}
group by customer_hk, customer_id