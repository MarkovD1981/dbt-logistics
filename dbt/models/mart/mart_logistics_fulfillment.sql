{{ config(materialized='table') }}

select
    fulfillment_id,
    order_id,
    shipped_date,
    shipped_qty,
    warehouse_id,
    warehouse_name
from {{ ref('fact_fulfillment') }}
