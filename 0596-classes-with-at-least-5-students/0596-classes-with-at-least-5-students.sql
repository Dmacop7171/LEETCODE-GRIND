-- Write your PostgreSQL query statement below
-- Write a solution to find all the classes that have at least five students.
select class 
from Courses 
group by class
having count(student) > 4
