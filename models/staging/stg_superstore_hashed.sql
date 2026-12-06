select
    to_hex(md5(upper(trim(customer_id))))  as customer_hk,
    to_hex(md5(upper(trim(product_id))))   as product_hk,
    to_hex(md5(cast(row_id as string)))    as order_line_hk,
    to_hex(md5(concat(coalesce(customer_name, ''), '||', coalesce(segment, '')))) as customer_hashdiff,
    to_hex(md5(concat(coalesce(product_name, ''), '||', coalesce(category, ''), '||', coalesce(sub_category, '')))) as product_hashdiff,
    'superstore_csv' as record_source,
    *
from {{ ref('stg_superstore') }}
