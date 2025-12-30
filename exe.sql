create database besant
use besant

create table departments(department_id int primary key,department_name varchar(15))
insert into departments	values(10,"HR"),(20,"IT"),(30,"Sales")
select * from departments

create table employees(emp_id int primary key,ename varchar(20) not null,department_id int,
foreign key(department_id) references departments(department_id))
insert into employees values(1,"Alice",10),(2,"Bob",20),(3,"Charlie",30),(4,"David",null)
select * from employees

create table projects(project_id int,project_name varchar(20),emp_id int,foreign key (emp_id) references employees(emp_id))
insert into projects values(1001,"Alpha",1),(1002,"Beta",2),(1003,"Gamma",2),(1004,"Delta",3)
select * from projects

select a.ename,b.department_name from employees as a inner join departments as b on a.department_id = b.department_id

select a.project_name,b.ename,b.department_id from projects as a
inner join employees as b on a.emp_id = b.emp_id

select a.ename,b.project_name,c.department_name from employees as a
inner join projects as b on a.emp_id = b.emp_id
inner join departments as c on a.department_id = c.department_id

select count(a.emp_id) as total,b.department_name from employees as a
inner join departments as b on a.department_id = b.department_id group by department_name

select count(project_id),emp_id from projects  group by emp_id having count(project_id) >1