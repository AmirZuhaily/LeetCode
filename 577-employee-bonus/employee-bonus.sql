-- Write your PostgreSQL query statement below
select Employee.name, Bonus.bonus
from Employee
left join Bonus on  Bonus.empId =  Employee.empId
where bonus.bonus < 1000 or 
bonus.bonus is NULL;  

/*
solution ask for keeping all rows in employee with bonus < 1000, so return employee bonus < 1000 or null
*/