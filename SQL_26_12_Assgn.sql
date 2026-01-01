show databases;
use employees;
show tables;
select * from employee_data;
insert into employee_data values (3,'Elven', 28, 'Development', 45000), (4, 'Sai', 24, 'Payroll', 22000), (5, 'Afila', 21, 'Development', 18000), (2, 'Lokesh', 25, 'HR', 15000), (6, 'Murali', 48, 'HR', 60000), (8, 'Nimisha', 25, 'BPO', 25000), (7, 'Vijay', 31, 'Testing', 89000), (9, 'Srinath', 25, 'Development', 20000), (10, 'Gokul', 26, 'Sales', 35000), (12, 'Loki', 27, 'Sales', 27000), (13, 'Vishnu', 31, 'HR', 30000), (11, 'Raji', 24, 'BPO', 15000), (14, 'Danish', 27, 'Payroll', 32000), (15, 'Marcus', 25, 'Testing', 20000);
desc employee_data;
select * from employee_data;
alter table employee_data add Location varchar(16);
alter table employee_data drop Location;

select * from employee_data where Salary > ( select avg (salary) from employee_data);

select * from employee_data where salary in (select salary from employee_data where department = 'Development');

select  e1.emp_id,
		e1.emp_Name,
        e1.age,
        e1.department,
        e1.salary,
        e1.location
from employee_data e1
where e1.salary > (
    select avg(e2.salary)
    from employee_data e2
    where e2.department = e1.department
    );