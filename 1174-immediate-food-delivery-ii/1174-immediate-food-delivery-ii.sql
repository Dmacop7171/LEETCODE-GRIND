-- Write your PostgreSQL query statement below
-- Write a solution to find the percentage of immediate orders in 
-- the first orders of all customers, rounded to 2 decimal places.
with newt as (select row_number() over ( partition by customer_id order by order_date) as r, *
from Delivery )
select round(100.0*sum(case when order_date = customer_pref_delivery_date then 1 else 0 end)/count(*),2) as immediate_percentage 
from newt
where r = 1