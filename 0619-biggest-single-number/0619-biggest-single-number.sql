-- Write your PostgreSQL query statement below
-- Find the largest single number. If there is no single number, report null.
SELECT MAX(num) AS num
FROM (
  SELECT num
  FROM MyNumbers
  GROUP BY num
  HAVING COUNT(*) = 1
) AS singles;