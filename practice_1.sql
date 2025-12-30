1) Data Definition Language(DDL)

create database office
use office
create table employee(reg_id int,ename varchar(20),department varchar(15),salary int)
alter table employee change ename emp_name varchar(20)
alter table employee add column age int
alter table employee drop column age
select * from employee
drop table employee
drop database employee

2) Data manipulation language(DML)

insert into employee values(101,"Anu","IT",40000),(102,"Banu","Sales",20000),
(103,"Arun","HR",45000),(104,"Charu","IT",50000),(105,"Devi","Sales",35000)
update employee set salary = 47000 where reg_id = 104
delete from employee where reg_id = 106
truncate table employee

3) Data Query Language(DQL)

select * from employee
select reg_id, department from employee
select * from employee where reg_id = 103
select * from employee where reg_id in (101,104,102)
select * from employee where department = "Sales"
select * from employee where salary>35000

select * from employee where department = "IT" and salary > 45000
select * from employee where department = "IT" or salary > 44000
select * from employee where not(department = "IT" and salary > 45000)
select * from employee where department = "IT" and not salary > 45000

select * from employee where emp_name like "A%"
select * from employee where emp_name like "A_u"
select * from employee where emp_name like "A%n"
select * from employee where salary between 35000 and 50000
select * from employee limit 3
select * from employee where salary between 35000 and 50000 limit 2

Aggregate function

select sum(salary) from employee
select max(salary) from employee
select min(salary) from employee
select count(reg_id) from employee
select count(*) from employee

order by

select * from employee where salary>35000 order by emp_name 
select * from employee where salary>35000 order by salary
select * from employee where salary>35000 order by emp_name desc  

select count(*),department from employee group by department
select count(*),department from employee group by department having count(*) = 2
select count(*) as total,department from employee group by department
select count(*),department from employee where salary between 20000 and 50000 group by department having count(*) = 2
select distinct department from employee
select sum(salary) as total,department from employee group by department having total>50000