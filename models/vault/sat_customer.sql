{{ config(materialized='incremental', unique_key=['customer_hk', 'customer_hashdiff']) }}

select distinct
s.customer_hk,
s.customer_hashdiff,
s.customer_name,
s.segment,
current_timestamp() as load_ts,
s.record_source
from {{ ref('stg_superstore_hashed') }} s
{% if is_incremental() %}
where not exists (
select 1
from {{ this }} t
where t.customer_hk = s.customer_hk
and t.customer_hashdiff = s.customer_hashdiff
)
{% endif %}