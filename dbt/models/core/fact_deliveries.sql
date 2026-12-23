{{ config(materialized='table') }}

select
    d.delivery_id,
    d.order_id,
    d.delivery_date,
    d.delivery_type,
    d.delivery_cost,
    d.status,
    d.warehouse_id,
    w.name as warehouse_name
from {{ ref('stg_deliveries') }} d
left join {{ ref('stg_warehouses') }} w on d.warehouse_id = w.warehouse_id
