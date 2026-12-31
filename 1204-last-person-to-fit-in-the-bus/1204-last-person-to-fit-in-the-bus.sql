-- Write your PostgreSQL query statement below
-- Write a solution to find the person_name of the last person that can fit on the bus without exceeding the weight limit. The test cases are generated such that the first person does not exceed the weight limit.
with newt as (SELECT person_name, turn,
    SUM(weight) OVER (ORDER BY turn) AS cum_weight
    FROM Queue)

select person_name
from newt
where cum_weight <= 1000
order by cum_weight desc
limit 1
