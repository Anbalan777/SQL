create table employee(id INT,name varchar(20),salary decimal(20));

-- DDL COmmand-- 
select * from employees;
insert into employee (id,name,salary) value (1,"karan",20);



alter table employee add  age int;
drop table employee;
truncate table employee; -- delete all data in the table

rename table employee  to employees;
rename table employees  to employee;

