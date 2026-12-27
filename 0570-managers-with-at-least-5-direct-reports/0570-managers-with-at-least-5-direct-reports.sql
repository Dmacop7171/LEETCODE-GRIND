-- Write a solution to find managers with at least five direct reports.
select m.name
from Employee as e join Employee as m on e.managerId = m.id
group by m.id ,  m.name
having count(m.id) >= 5
