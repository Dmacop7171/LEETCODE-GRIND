-- Write your PostgreSQL query statement below
-- Write a solution to report the ids and the names of all managers, the number of employees who report directly to them, and the average age of the reports rounded to the nearest integer.

-- Return the result table ordered by employee_id.
select m.employee_id , m.name , count(e.employee_id) as reports_count , round(avg(e.age)) as average_age
from Employees as m join Employees as e on m.employee_id = e.reports_to
group by m.employee_id , m.name
order by m.employee_id