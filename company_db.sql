show databases;
create database company_db;
use company_db;
create table employees(id int auto_increment primary key,
					f_name varchar(30) not null,
                    l_name varchar(30),
                    age int check(age >= 18),
                    email varchar(50) unique,
                    gender enum("male","female","others"),
                    status enum("active","inactive") default "active");
                    
describe employees;
select * from employees;
select f_name,age from employees;
insert into employees(f_name,l_name,age,email,gender,status)values("arun","s",23,"arun@gmail.com","male","active"),
                                                                  ("amal","k",22,"amal@gmail.com","male","inactive"),
                                                                  ("anju","l",32,"anju@gmail.com","female","active"),
                                                                  ("allu","a",22,"allu@gmail.com","male","active"),
                                                                  ("ammu","h",19,"ammu@gmail.com","female","inactive");
select * from employees where id = 2;
select f_name,age,status from employees where id = 2;
alter table employee rename column f_name to  first_name;
alter table employee rename column l_name to  last_name;
alter table employee add column salary decimal(10,2);
alter table employee drop column last_name;
alter table employee rename to employees;
alter table employees modify email varchar (150);
update employees set age = 26 where id = 1;
update employees set status = "active" where id = 2;
update employees set age = 26,email ="abc@gmail.com" where id = 2;
delete from employees where id = 2;
delete from employees;
truncate table employees;
drop table employees;
select * from employees where age = 23;
select f_name,email from employees where gender = "male";
select * from employees where gender <> "male";
select * from employees where age = 23 and gender = "male";
select * from employees where status = "inactive" or age = 22;
select * from employees where age > 20 and age < 25;
select * from employees where age between 20 and 25;
select * from employees order by age;
select * from employees order by age desc;
select * from employees order by f_name;
select * from empolyees order by f_name desc;

select * from employees limit 2;

select f_name,age from employees order by age desc limit 1; 
