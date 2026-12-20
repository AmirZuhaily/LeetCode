-- Write your PostgreSQL query statement below
/*
keep all customer with 0 order
*/

select Customers.name as Customers
from Customers
left join Orders on Customers.id = Orders.customerId
where orders.id is null;
