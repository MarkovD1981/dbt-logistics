select
    delivery_id,
    delivery_cost
from {{ ref('fact_deliveries') }}
where delivery_cost < 0
