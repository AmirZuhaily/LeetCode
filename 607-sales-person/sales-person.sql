-- Write your PostgreSQL query statement below
select s.name
from SalesPerson s
left join(
    Select distinct o.sales_id
    from orders o
    join company c on o.com_id = c.com_id
    where c.name = 'RED'     
) r on s.sales_id = r.sales_id
where r.sales_id is NULL;