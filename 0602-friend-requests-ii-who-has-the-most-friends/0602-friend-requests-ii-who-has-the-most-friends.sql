-- Write your PostgreSQL query statement below
with req_count as (select requester_id as id , count(*) as cnt
from RequestAccepted
group by requester_id),

acc_count as (
    select accepter_id as id , count(*) as cnt
    from RequestAccepted
    group by accepter_id
) ,
newt as (SELECT id, cnt FROM req_count
  UNION ALL
  SELECT id, cnt FROM acc_count)

select id , sum(cnt) as num
from newt
group by id
order by num desc
limit 1
