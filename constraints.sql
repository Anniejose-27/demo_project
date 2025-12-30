use office
create table salary(s_id int primary key,s_range int)
insert into salary values(1,50000),(2,60000),(3,70000)
insert into salary values(4,25000),(5,30000),(6,45000)
select * from salary

create table dept(dept_id int primary key,dname varchar(20))
insert into dept values(1,"hr"),(2,"f_dev"),(3,"b_dev"),(4,"sql_dev")
insert into dept values(5,"devops"),(6,"Cyber_security")
select * from dept

create table office(reg_id int auto_increment primary key,ename varchar(20),sid int,did int
,foreign key(sid) references salary(s_id),foreign key(did) references dept(dept_id))
insert into office values(101,"Anu",1,2),(102,"Arun",2,3),(103,"Banu",1,3),(104,"Charu",3,4),
(105,"Balu",2,1),(106,"Devi",1,2),(107,"Hari",3,3),(108,"Gayu",1,2),(109,"Mano",1,1),(110,"Jenifer",3,4)
select * from office

create table off_details(s_no int primary key,reg_id int,ename varchar(20) not null,age int check (age>=18),place varchar
(20) default "General",foreign key(reg_id) references office(reg_id))
insert into off_details values(1,101,"Anu",20,"Chennai"),(2,102,"Arun",23,"Madurai"),(3,103,"Banu",25," "),
(8,108,"Gayu",27,"Trichy"),(10,110,"Jenifer",19,"Chennai")
insert into off_details value(4,104,"Charu",26,"Theni"),(5,105,"Balu",24,"Chennai"),(6,106,"Devi",27,"Madurai")
update off_details set place = "Coimbatore" where s_no = 3
select * from off_details

select a.reg_id, a.ename,b.age,b.place from office as a 
inner join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place from office as a 
left join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place from office as a 
right join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place from office as a 
cross join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place from office as a 
left join off_details as b on a.reg_id = b.reg_id
union
select a.reg_id, a.ename,b.age,b.place from office as a 
right join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place from office as a 
left join off_details as b on a.reg_id = b.reg_id
union all
select a.reg_id, a.ename,b.age,b.place from office as a 
right join off_details as b on a.reg_id = b.reg_id

select a.reg_id, a.ename,b.age,b.place,c.s_range,d.dname from office as a 
inner join off_details as b on a.reg_id = b.reg_id
inner join salary as c on a.sid = c.s_id
inner join dept as d on a.did = d.dept_id

create view demosql as
select a.reg_id,a.ename,b.age,b.place from office as a
left join off_details as b on a.reg_id = b.reg_id
select * from demosql
select * from demosql where place is null
select * from demosql where place is not null
select reg_id,ename,ifnull(place,"others") as place from demosql
select reg_id,ename,ifnull(age,"others") as age from demosql