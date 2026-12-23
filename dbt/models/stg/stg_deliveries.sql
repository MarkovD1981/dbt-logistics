{{ config(materialized='view') }}

select
    delivery_id::bigint        as delivery_id,
    order_id::bigint           as order_id,
    delivery_date::timestamp   as delivery_date,
    delivery_type::text        as delivery_type,
    delivery_cost::numeric(18,2) as delivery_cost,
    status::text               as status,
    warehouse_id::bigint       as warehouse_id,
    _loaded_at::timestamp      as loaded_at
from {{ source('raw_logistics', 'deliveries') }}
where delivery_id is not null
