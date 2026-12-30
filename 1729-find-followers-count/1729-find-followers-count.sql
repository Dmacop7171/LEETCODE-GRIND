-- Write your PostgreSQL query statement below
-- Write a solution that will, for each user, return the number of followers.
select user_id , count(*) as followers_count
from Followers 
group by user_id
order by user_id