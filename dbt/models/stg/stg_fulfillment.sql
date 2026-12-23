{{ config(materialized='view') }}

select
    fulfillment_id::bigint     as fulfillment_id,
    order_id::bigint           as order_id,
    shipped_date::timestamp    as shipped_date,
    shipped_qty::numeric(18,3) as shipped_qty,
    warehouse_id::bigint       as warehouse_id,
    _loaded_at::timestamp      as loaded_at
from {{ source('raw_logistics', 'fulfillment') }}
where fulfillment_id is not null
