
  
    



create or replace transient  table dbt_learn.dbt_workshop_bblah_a6f145.customer_order_rankings
    
    
    
    
    as (with customers as (

    select
        customer_id,
        first_name,
        last_name

    from dbt_learn.dbt_workshop_bblah_a6f145.dim_customers

),

order_counts as (

    select
        customer_id,
        count(order_id) as total_orders

    from dbt_learn.dbt_workshop_bblah_a6f145.fct_orders

    group by customer_id

),

customer_totals as (

    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        coalesce(order_counts.total_orders, 0) as total_orders

    from customers
    left join order_counts
        on customers.customer_id = order_counts.customer_id

)

select
    customer_id,
    first_name,
    last_name,
    total_orders,
    dense_rank() over (order by total_orders desc) as order_rank

from customer_totals
    )
;



  