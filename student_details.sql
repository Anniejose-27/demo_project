create database Stu_details
use Stu_details
create table student(reg_id int,sname varchar(20),age int,dob date)
select * from student
drop table student
drop database Stu_details
create database stu_record
use stu_record
create table student(reg_id int,sname varchar(20),age int,dob date)
select * from student
alter table student change reg_id roll_no int
alter table student add column place varchar(20)
alter table student drop column age


create database school
use school
create table student(reg_id int,sname varchar(20),dob date,tamil int, english int, 
maths int,total int)
insert into student(reg_id,sname,dob,tamil,english,maths,total) 
values (101,"Anu","2002-01-21",90,90,90,270)
select * from student
insert into student values (102,"Arun","2005-02-16",99,99,99,297),
(103,"Banu","2004-06-25",95,95,95,285)
update student set dob = "2003-03-23" where reg_id = 102
delete from student where reg_id= 103
insert into student values 
(103,"Banu","2004-06-25",95,95,95,285),(104,"Raj","2001-01-11",80,80,80,240),(105,"Ram","2006-04-27",98,98,98,294)
select reg_id,sname,dob from student 
select * from student where reg_id in (101,103,105)
select * from student where reg_id >=103
select * from student where total > 280
alter table student drop column tamil
alter table student drop column english
alter table student drop column maths
alter table student drop column total
insert into student values 
(106,"Ramya","2001-01-01"),(107,"Racheal","2002-02-02"),(108,"Ramesh","2003-03-03")
alter table student add column age int
alter table student drop column age
select * from office

create table office(reg_id int,sname varchar(20),dob date,age int,department varchar(10),salary int)
insert into office values 
(101,"Banu","2004-06-25",25,"java",25000),(102,"Raj","2001-01-11",27,"python",26000),(103,"Ram","2006-04-27",30,"dot net",35000)
insert into office values 
(104,"Anu","2004-07-24",29,"java",27000),(105,"Rajesh","2001-01-16",22,"python",34000),(106,"Ramya","2008-04-27",19,"dot net",15000)

select * from office where age = 30 and reg_id = 103
select * from office where age = 30 or reg_id = 105
select * from office where not(age = 30 or reg_id = 105)
select * from office where not(age = 30 and reg_id = 103)


create table Employees(emp_id int,ename varchar(20),department varchar(10),salary int,age int)
insert into Employees values 
(1,"Aditi Singh","HR",40000,28),(2,"Raj Mehta","IT",75000,32),(3,"Sneha Reddy","Sales",55000,30),
(4,"Karan Verma","IT",80000,35),(5,"Priya Nair","HR",45000,26),(6,"Ravi Kumar","Sales",60000,29),
(7,"Mohit Jain","IT",90000,40),(8,"Pooja Shah","HR",38000,25)
select * from Employees
select * from Employees where not (department = "HR" and age = 30)
select * from Employees where (department in ("HR","IT","Sales")) and salary>60000
select * from Employees where department = "IT" and salary>70000
select * from Employees where salary <= 45000
select * from Employees where emp_id in (2,4,7)
select * from Employees where salary > 50000
select * from Employees where department in ("HR","Sales")
delete from Employees where department = "Sales" and age<28
delete from Employees where age>38



select * from Employees 
select * from Employees where ename like "R%"
select * from Employees where ename like "P___a%"
select * from Employees where salary between 45000 and 70000
select * from Employees limit 4


select * from office
alter table office change sname emp_name varchar(20)
alter table office change reg_id roll_no int

use school
select sum(salary) from Employees
select max(salary) from Employees
select min(salary) from Employees
select count(*) from Employees
select count(salary) from Employees
select avg(salary) from Employees
select * from Employees where ename like "%a"  order by salary desc limit 1 
select count(*),department from Employees group by department
select count(*),department from Employees group by department having count(*) = 3
select count(*) as Total,department as Field from Employees group by department having count(*) = 3
select count(*),department from Employees where salary between 40000 and 90000 group by department having count(*) = 3
select distinct department from Employees
select distinct * from Employees
select sum(salary) as Total,department as Field from Employees group by department having Total =2	
