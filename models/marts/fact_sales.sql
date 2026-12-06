{{ config(materialized='table') }}

select
    l.order_line_hk,
    l.order_id,
    l.row_id,
    l.customer_hk,
    l.product_hk,
    s.order_date,
    s.ship_date,
    s.ship_mode,
    s.country,
    s.city,
    s.state,
    s.postal_code,
    s.region,
    s.sales,
    s.quantity,
    s.discount,
    s.profit
from {{ ref('link_order_line') }} l
join {{ ref('sat_order_line') }} s on l.order_line_hk = s.order_line_hk
