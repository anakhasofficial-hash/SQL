create database company_db2;
use company_db2;
create table departments(department_id int auto_increment primary key,
                         department_name varchar(50),
                         location varchar(50));
                         
insert into departments(department_name,location)values("IT","kochi"),
                                                       ("HR","trivandrum"),
                                                       ("Fnance","Kochi"),
                                                       ("Marketing","calicut"),
                                                       ("sales","thrissur");
                                                       
create table employees(employee_id int auto_increment primary key,
                       employee_name varchar(50),
                       age int,
                       salary decimal(10,2),
                       experience int,
                       city varchar(50),
                       department_id int,
                       foreign key(department_id) references departments(department_id) on delete cascade)auto_increment = 101;
                       
insert into employees(employee_name,age,salary,experience,city,department_id) values("Arun",25,35000,2,"Kochi", 1),
                                                                                    ("Meera",29,48000,5,"Trivandrum",1),
                                                                                    ("Rahul",32,55000,8,"Kochi",3),
                                                                                    ("Anjali",27,42000,4,"Calicut",4),
                                                                                    ("Vishnu",35,65000,10,"Thrissur",5),
                                                                                    ("Sneha",24,30000,1,"Kochi",2),
                                                                                    ("Nikhil",31,52000,7,"Trivandrum",1),
																					("Athira",28,45000,5,"Kochi",3),
																					("Suresh",40,75000,15,"Thrissur",5),
																					("Diya",26,38000,3,"Calicut",4),
																					("Amal",30,50000,6,"Kochi",1),
																					("Fathima",33,60000,9,"Trivandrum",2),
																					("Kiran",29,47000,5,"Kochi",3),
																					("Neethu",27,41000,3,"Calicut",4),
																					("Joel",36,68000,11,"Thrissur",5);
select * from employees;
select employee_name,salary,city from employees;
select * from employees where salary > 50000;
select * from employees where experience > 5;
select * from employees where age between 25 and 30;
select distinct city from employees;
select distinct department_id from employees;
select distinct city,department_id from employees; 
select employee_name,department_name from departments join employees on departments.department_id = employees.department_id;
select employee_name,salary,department_name from departments join employees on departments.department_id = employees.department_id;
SELECT employee_name FROM employees JOIN departments ON employees.department_id = departments.department_id WHERE departments.department_name = 'IT';
select employee_name,departments.department_name from departments join employees on  departments.department_id = employees.department_id where departments.location = "kochi";
select department_id ,count(*) as no_employees from employees group by department_id;
select department_id ,count(*) as num_employees from employees group by department_id having count(*) > 2;
select department_id , avg(salary) as avg_salary from employees group by department_id having avg(salary) > 50000;
select department_id , max(salary) as max_salary from employees group by department_id having max(salary) > 60000;
select employee_name,salary from employees order by salary desc limit 5;
select employee_name, salary from employees order by salary limit 3;
select employee_name from employees order by employee_name limit 5;
select employee_name, salary from employees where salary > (select avg(salary) from employees);
select employee_name,salary from employees where salary = (select max(salary) from employees);
select employee_name, experience from employees where experience > (select avg(experience) from employees);
select employee_name from employees where department_id = (select department_id from employees where employee_name = "Arun");
select employee_name from employees where salary > (select salary from employees where employee_name = "anjali");