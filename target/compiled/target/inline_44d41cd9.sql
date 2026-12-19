with orders as  (
   
   select id as order_id,
        customer_id,
        order_date,
        status
   from dbt_learn.dbt_workshop_bblah_a6f145.stg_orders

),

final as (

   select
       orders.*
   from orders
   
)

select * 
from final