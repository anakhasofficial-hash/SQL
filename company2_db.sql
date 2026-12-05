create database company2_db;
use company2_db;
select * from employee;
select location,count(*) from employee group by location having count(*) >100;
select job,count(*) from employee group by job;
select location,avg(age) from employee group by location;
select distinct location from employee;
select job,avg(age) from employee group by job having avg(age) > 40;
select first_name,last_name from employee where location = "india"
union
select first_name,last_name from employee where location = "uk";