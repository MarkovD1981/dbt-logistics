{{ config(materialized='table') }}

select
    delivery_date::date        as date_id,
    delivery_type,
    count(distinct delivery_id) as deliveries_count,
    sum(delivery_cost)          as total_delivery_cost,
    avg(delivery_cost)          as avg_delivery_cost
from {{ ref('fact_deliveries') }}
where status not in ('cancelled', 'returned')
group by 1, 2
