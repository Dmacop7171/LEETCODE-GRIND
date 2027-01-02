-- Write your PostgreSQL query statement below
WITH daily AS (
  select visited_on , sum(amount) as day_total
  from Customer 
  group by visited_on
),
moving AS (
  SELECT visited_on,
       SUM(day_total) OVER (
         ORDER BY visited_on
         ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
       ) AS amount
  FROM daily
)
SELECT visited_on,
       amount,
       ROUND( amount / 7 , 2) AS average_amount
FROM moving
WHERE visited_on >= (SELECT MIN(visited_on) + 6 FROM daily)
ORDER BY visited_on;