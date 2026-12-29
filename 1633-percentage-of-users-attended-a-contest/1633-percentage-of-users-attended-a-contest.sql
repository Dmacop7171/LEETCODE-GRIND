-- Write your PostgreSQL query statement below
-- Write a solution to find the percentage of the users registered in 
-- each contest rounded to two decimals.
select contest_id, 
round(count(distinct user_id) * 100.0 /(select count(user_id) from Users) ,2) as percentage
from  Register
group by contest_id
order by percentage desc,contest_id
