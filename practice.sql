create database employee_db;
use employee_db;
create table Employeetable(emp_id int primary key,
                           emp_name varchar(20),
                           department varchar(20),
                           salary int,
                           city varchar(30));
insert into Employeetable(emp_id,emp_name,department,salary,city)values(1,'Rajesh','IT',50000,'Kochi'),
                                                                       (2,'Anu','HR',45000,'Trivandrum'),
                                                                       (3,'Arun','IT',60000,'Kochi'),
                                                                       (4,'Sneha','Finance',55000,'Calicut'),
                                                                       (5,'Divya','HR',48000,'Kochi'),
                                                                       (6,'Amal','Finance',65000,'Trivandrum');
select * from Employeetable;


create table Projecttable(project_id int primary key,
						  emp_id int,
                          project_name varchar(20),
                          foreign key (emp_id) references Employeetable(emp_id) on delete cascade);
insert into Projecttable(project_id,emp_id,project_name)values(101,1,'ERP'),
                                                              (102,3,'AI System'),
                                                              (103,1,'CRM'),
                                                              (104,5,'Payroll'),
                                                              (105,6,'Banking App');
                                                              
select emp_name,salary from Employeetable order by salary desc;
select max(salary) as max_salary,min(salary) as min_salary from Employeetable; 
select department ,sum(salary) as total_salary from Employeetable group by department;
select department , avg(salary) as avg_salary from Employeetable group by department having avg(salary) > 50000;
select department, count(*) as count_employee from Employeetable group by department having count(*) > 1;
select emp_name,project_name from Projecttable right join Employeetable on Projecttable.emp_id = Employeetable.emp_id;
select emp_name,count(project_id) from Projecttable join Employeetable on Projecttable.emp_id = Employeetable .emp_id group by Employeetable.emp_name having count(Projecttable.project_id) > 1; 
select department,count(*) as total_employee from Employeetable group by department;
select emp_name from Employeetable where left (emp_name,1) = 'A';
select emp_name from Employeetable where city = "Trivandrum";
select emp_name,salary from Employeetable where salary between 45000 and 60000;
select sum(salary) from Employeetable join Projecttable on Employeetable.emp_id = Projecttable.emp_id;
select emp_name from Employeetable where city = "Kochi" and salary > 45000;
select emp_name,department from Employeetable;
select emp_name,salary from Employeetable where salary > 55000;
select emp_name , city from Employeetable where city != "kochi";
select emp_name from Employeetable where department = "Finance";
select emp_name from Employeetable where right (emp_name,1) = "a";
select department, avg(salary) from Employeetable group by department;
select department, sum(salary) as total_salary from Employeetable group by department order by total_salary desc limit 1;
select city, count(emp_name) from Employeetable group by city;
select department , count(*) as num_employees from Employeetable group by department order by num_employees asc limit 1 ;
select salary,count(*) from Employeetable group by salary having count(*) > 1;
select emp_name,project_name from Employeetable join Projecttable on Employeetable.emp_id = Projecttable.emp_id;
select emp_name,project_name from Employeetable left join projecttable on Employeetable.emp_id = Projecttable.emp_id
union
select emp_name,project_name from Employeetable right join projecttable on Employeetable.emp_id = Projecttable.emp_id;
select emp_name from Employeetable left join projecttable on Employeetable.emp_id = Projecttable.emp_id where project_id is null;
select emp_name from Employeetable join projecttable on Employeetable.emp_id = Projecttable.emp_id where project_name = "Payroll";
select emp_name,project_name from Employeetable join projecttable on Employeetable.emp_id = Projecttable.emp_id where city = "Kochi";
select emp_name,count(*) as num_projects from Employeetable join projecttable on Employeetable.emp_id = Projecttable.emp_id group by emp_name;
select emp_name,salary from Employeetable where salary > (select avg(salary) from Employeetable) ;