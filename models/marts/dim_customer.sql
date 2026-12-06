{{ config(materialized='table') }}

select
    h.customer_hk,
    h.customer_id,
    s.customer_name,
    s.segment
from {{ ref('hub_customer') }} h
join {{ ref('sat_customer') }} s on h.customer_hk = s.customer_hk
