select
    d.delivery_id,
    d.delivery_date,
    o.order_date
from {{ ref('fact_deliveries') }} d
join {{ ref('stg_orders') }} o on d.order_id = o.order_id
where d.delivery_date < o.order_date
