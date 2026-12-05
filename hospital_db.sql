create database hospital_db;
use hospital_db;
create table doctor(id int auto_increment primary key,
					name varchar(20),
                    specialized varchar(30),
                    experience int);
                    
create table patient(id int auto_increment primary key,
					 name varchar(20),
                     age int,
                     desease varchar(20),
                     bill_amt int,
                     doctor_id int,
                     foreign key (doctor_id) references doctor(id) on delete cascade);

insert into doctor(name,specialized,experience)values("arun","psych",4),
													 ("rahul","dental",3),
                                                     ("amal","surgen",5);
                                                     
insert into patient(name,age,desease,bill_amt,doctor_id)values("vinu",23,"fever",1200,1),
															  ("surya",44,"surgery",50000,3),
                                                              ("ram",33,"checkup",65000,2);
                                                              
select * from patient;
select doctor_id,count(*)as total from patient group by doctor_id;
select doctor_id,sum(bill_amt) as total_bill from patient group by doctor_id;
select doctor_id,avg(bill_amt) as avg_bill from patient group by doctor_id;
select doctor_id,max(bill_amt) as heighest from patient group by doctor_id;
