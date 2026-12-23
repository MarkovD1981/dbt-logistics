{{ config(materialized='view') }}

select
    warehouse_id::bigint       as warehouse_id,
    name::text                 as name,
    region_id::bigint          as region_id,
    _loaded_at::timestamp      as loaded_at
from {{ source('raw_logistics', 'warehouses') }}
where warehouse_id is not null
