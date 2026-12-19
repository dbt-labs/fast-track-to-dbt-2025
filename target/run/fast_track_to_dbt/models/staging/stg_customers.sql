
  create or replace   view dbt_learn.dbt_workshop_bblah_a6f145.stg_customers
  
  
  
  
  as (
    select
    id as customer_id,
    first_name,
    last_name

from raw.jaffle_shop.customers
  );

