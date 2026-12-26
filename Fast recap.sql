use recap;
drop table employees;
show databases;
select * from employee where name<>"Devaraj"; -- not equal
select * from employee ;
select * from employee where department="IT" or department="Sales";
-- or
select * from employee where department in ("IT","Sales");

select * from employee where department  not in ("IT","Sales");
select * from employee where salary between 50000 and 90000 limit 3;
select * from employee limit 5;

-- Like and wildcard
SET SQL_SAFE_UPDATES = 0; -- off the safe update-- 
select * from  employee where emp_name like '%A'; -- ends with a
 select * from  employee where emp_name like 'A%'; -- starts with a
 select * from  employee where emp_name like '%a%'; -- middle  with a
select * from  employee where emp_name like '____a%'; -- ends with a

update  employee  set city="Covai" where city="Coimbatore";
select distinct department from employee;