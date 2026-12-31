{{ config(materialized='incremental', unique_key=['product_hk', 'product_hashdiff']) }}

select distinct
s.product_hk,
s.product_hashdiff,
s.product_name,
s.category,
s.sub_category,
current_timestamp() as load_ts,
s.record_source
from {{ ref('stg_superstore_hashed') }} s
{% if is_incremental() %}
where not exists (
select 1
from {{ this }} t
where t.product_hk = s.product_hk
and t.product_hashdiff = s.product_hashdiff
)
{% endif %}