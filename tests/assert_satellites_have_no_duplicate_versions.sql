-- A satellite may hold several versions of a key, but each version only once.
-- The test fails if this query returns a row.
select 'sat_customer' as satellite, customer_hk as hash_key, customer_hashdiff as hashdiff, count(*) as copies
from {{ ref('sat_customer') }}
group by customer_hk, customer_hashdiff
having count(*) > 1

union all

select 'sat_product' as satellite, product_hk as hash_key, product_hashdiff as hashdiff, count(*) as copies
from {{ ref('sat_product') }}
group by product_hk, product_hashdiff
having count(*) > 1
