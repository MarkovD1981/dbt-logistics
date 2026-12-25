select
    fulfillment_id,
    shipped_qty
from {{ ref('fact_fulfillment') }}
where shipped_qty <= 0
