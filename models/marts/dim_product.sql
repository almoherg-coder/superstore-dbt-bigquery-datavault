{{ config(materialized='table') }}

-- Some product IDs have more than one name/category in the source.
-- Rule: the version used in the most recent order wins.
with usage as (
    select
        product_hk,
        product_hashdiff,
        max(order_date) as last_order_date,
        count(*) as order_lines
    from {{ ref('stg_superstore_hashed') }}
    group by product_hk, product_hashdiff
),

ranked as (
    select
        h.product_hk,
        h.product_id,
        s.product_name,
        s.category,
        s.sub_category,
        row_number() over (
            partition by h.product_hk
            order by u.last_order_date desc, u.order_lines desc, s.product_name
        ) as rn
    from {{ ref('hub_product') }} h
    join {{ ref('sat_product') }} s on h.product_hk = s.product_hk
    join usage u on s.product_hk = u.product_hk and s.product_hashdiff = u.product_hashdiff
)

select product_hk, product_id, product_name, category, sub_category
from ranked
where rn = 1
