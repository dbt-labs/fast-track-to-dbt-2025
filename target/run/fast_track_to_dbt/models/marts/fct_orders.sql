
  
    



create or replace transient  table dbt_learn.dbt_workshop_bblah_a6f145.fct_orders
    
    
    
    
    as (with orders as  (
   
   select id as order_id,
        user_id as customer_id,
        order_date,
        status
   from raw.jaffle_shop.orders

),

final as (

   select
       orders.*
   from orders
   
)

select * 
from final
    )
;



  