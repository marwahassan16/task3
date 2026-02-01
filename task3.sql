//1

select id,movie,description,rating
from Cinema
where id % 2 = 1 
and description !='boring'
Order by rating desc  ;

//2

Select p.project_id,Round(AVG(e.experience_years),2) AS average_years
from Project p
left join Employee e
 ON p.employee_id = e.employee_id
Group by p.project_id ;

//3

SELECT DATE_FORMAT(trans_date,'%Y-%m') AS month,country,
count(*) AS trans_count,count(Case when state='approved' Then 1 END) AS approved_count,
sum(amount) AS trans_total_amount,
 sum(Case when state='approved' then amount else 0 END) 
 AS approved_total_amount
from Transactions
Group by DATE_FORMAT(trans_date,'%Y-%m'),country
order by month, country ;

//4

select teacher_id, COUNT(*) cnt 
FROM (Select distinct teacher_id, subject_id from Teacher) t 
Group by teacher_id;

//5

select e.employee_id
from Employees e
left join Employees m on e.manager_id=m.employee_id
where e.salary <30000
AND e.manager_id is NOT NULL
AND m.employee_id is NULL
order by e.employee_id ;

//6

select
case  when id % 2 = 0 THEN id - 1
 when id != (select MAX(id) from Seat) Then id + 1 else id 
END AS id,student
From Seat
order by id;

//7

select employee_id, department_id 
from Employee 
where primary_flag ='Y'
union
select employee_id, department_id 
from Employee 
where employee_id
 IN (select employee_id 
from Employee
 Group BY employee_id 
 Having COUNT(*) = 1);

 //7(2)

 Create index idx_applogs_optimized
ON  AppLogs (service_name, created_at desc)
Include(status_code)
with (fillfactor=90,online= on) ;

//8

لأن ال index مش معمول علي كل الاعمدة المطلوبة فهنحتاج نعمل covering index علشان نمنع الرجوع لل data pages

//9

create procedure sp_ApplyCategoryDiscount
@CatID int,@DiscountPercent decimal(5,2)
AS
BEGIN
UPDATE products
set price=
case
when price-(price*@DiscountPercent/100)<min_price
then min_price else price-(price*@DiscountPercent/100)
end
where category_id = @CatID;
END;

//10

create view VIPCustomers_v AS
select c.name,c.email,sum(o.total_amount) AS total_spent
from Customers c
JOIN Orders o
on c.customer_id=o.customer_id
group by
c.customer_id,c.name,c.email
Having sum(o.total_amount)>5000;


