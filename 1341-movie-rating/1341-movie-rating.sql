-- Write your PostgreSQL query statement below
with newt as (select u.user_id  , u.name , count(r.user_id)
from Users as u left join  MovieRating as r  on u.user_id = r.user_id
group by u.user_id , u.name
order by count desc, u.name 
limit 1) ,
newt2 as (select m.title , avg(mr.rating) as avg_rating
from Movies as m left join MovieRating as mr on m.movie_id = mr.movie_id
where to_char(mr.created_at , 'yyyy-mm') = '2020-02'
group by m.title
order by avg_rating desc , m.title
limit 1
) 

select name as results 
from newt
union all
select title
from newt2
