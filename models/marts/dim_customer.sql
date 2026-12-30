{{ config(materialized='table') }}

with usage as (
select
customer_hk,
customer_hashdiff,
max(order_date) as last_order_date,
count(*) as order_lines
from {{ ref('stg_superstore_hashed') }}
group by customer_hk, customer_hashdiff
)

select h.customer_hk, h.customer_id, s.customer_name, s.segment
from {{ ref('hub_customer') }} h
join {{ ref('sat_customer') }} s on h.customer_hk = s.customer_hk
join usage u on s.customer_hk = u.customer_hk
and s.customer_hashdiff = u.customer_hashdiff
qualify row_number() over (
partition by h.customer_hk
order by u.last_order_date desc, s.load_ts desc, u.order_lines desc, s.customer_hashdiff
) = 1