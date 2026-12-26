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
select * from employee  order by salary desc;
select * from employee  where city="Covai"order by salary desc;
select * from employee  order by (case department 
when "IT" then 1
when "HR" then 2 when "Finance" then 3 when "Sales" then 4 else 100 end 
); -- custom sort-- 

select emp_name, case when salary >50000 then "High"  else 
"avg "end from employee; 

-- Function math


select count(*) no_of_managers from employee;
select avg(salary) avg_salary from employee;
select max(salary) max_salary from employee;
select min(salary) min_salary from employee;
select sum(salary) sum_of_all_salary from employee;

-- string function
select ucase(emp_name) ucasename from employee;
select upper(emp_name) ucasename from employee;
select lcase(emp_name) ucasename from employee;
select lower(emp_name) ucasename from employee;

select length(emp_name) ucasename from employee;
select substr(emp_name,2,5) from employee;

select trim(emp_name) from employee;

select replace(city,"Covai", "Coimbatore") from employee;
select emp_name,char_length(emp_name) from employee;
select concat("Rs:" ,Format( salary,0))  salary from employee;
select emp_name,left(emp_name,2) from employee;
select emp_name,right(emp_name,2) from employee;
alter table employee add column end_date datetime;

update employee set end_date="2026-10-10 23:23:23";
alter table employee add column times timestamp;
select now(); --  return the currentr data and time
select date(now());