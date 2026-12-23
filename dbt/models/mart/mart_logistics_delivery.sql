{{ config(materialized='table') }}

select
    delivery_id,
    order_id,
    delivery_date,
    delivery_type,
    delivery_cost,
    status,
    warehouse_id,
    warehouse_name
from {{ ref('fact_deliveries') }}
