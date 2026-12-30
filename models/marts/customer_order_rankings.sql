with customers as (

    select
        customer_id,
        first_name,
        last_name
    from {{ ref('dim_customers') }}

),

orders_by_customer as (

    select
        customer_id,
        count(distinct order_id) as total_orders
    from {{ ref('fct_orders') }}
    group by customer_id

),

customer_order_totals as (

    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        coalesce(orders_by_customer.total_orders, 0) as total_orders
    from customers
    left join orders_by_customer using (customer_id)

)

select
    customer_id,
    first_name,
    last_name,
    total_orders,
    dense_rank() over (order by total_orders desc) as order_rank
from customer_order_totals
