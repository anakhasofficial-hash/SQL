create database college_db;
use college_db;
create table department(dep_id int auto_increment primary key,
					   dep_name enum("mech","cse","eee","ai"),
                       hod varchar(50));

create table student (student_id int auto_increment primary key,
					  student_name varchar(50),
                      student_age int,
                      department_id int,
                      foreign key(department_id) references department(dep_id) on delete cascade);

insert into department(dep_name,hod)values("ai","nivedh"),
										  ("cse","arun"),
                                          ("eee","anju"),
                                          ("mech","allu");
                                          
insert into student(student_name,student_age,department_id)values("amal",23,1),
																  ("arjum",21,1),
                                                                  ("ammu",22,2),
                                                                  ("akku",20,1),
                                                                  ("aksa",19,3);
                                                                  
show tables;  
select * from department,student;
select dep_name,student_name from department join student on department.dep_id = student.department_id;
select dep_name,student_name from department join student on department.dep_id = student.department_id where dep_name = "ai";
