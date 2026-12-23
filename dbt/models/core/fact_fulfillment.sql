{{ config(materialized='table') }}

select
    f.fulfillment_id,
    f.order_id,
    f.shipped_date,
    f.shipped_qty,
    f.warehouse_id,
    w.name as warehouse_name
from {{ ref('stg_fulfillment') }} f
left join {{ ref('stg_warehouses') }} w on f.warehouse_id = w.warehouse_idy

