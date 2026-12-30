-- Joining the fact to its dimensions must not add or lose sales.
-- The test fails if this query returns a row.
with staging as (
    select count(*) as row_count, coalesce(sum(sales), 0) as total_sales
    from {{ ref('stg_superstore') }}
),

star as (
    select count(*) as row_count, coalesce(sum(f.sales), 0) as total_sales
    from {{ ref('fact_sales') }} f
    join {{ ref('dim_customer') }} c on f.customer_hk = c.customer_hk
    join {{ ref('dim_product') }} p on f.product_hk = p.product_hk
)

select
    staging.row_count as staging_rows,
    star.row_count as star_rows,
    staging.total_sales as staging_sales,
    star.total_sales as star_sales
from staging
cross join star
where staging.row_count != star.row_count
   or abs(staging.total_sales - star.total_sales) > 0.01
