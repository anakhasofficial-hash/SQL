create database db_bookstore;
use db_bookstore;
create table author(author_id int auto_increment primary key,
					 author_name varchar(30),
                     country varchar(20),
                     experience int);
                     
create table book(book_id int auto_increment primary key,
				  book_name varchar(20),
                  price decimal,
                  stock int,
                  auther_id int,
				  foreign key(auther_id) references author (author_id) on delete cascade);

insert into author(author_name,country,experience)values("shakesphere","India",10),
														("adithya","Russia",12),
                                                        ("augestin","UK",5),
                                                        ("rahul","USA",7),
                                                        ("Alexandra","USA",3);
                                                        
insert into book(book_name,price,stock,auther_id)values("Rain",150.00,10,1),
													   ("shadows",230.00,11,3),
                                                       ("wings",121.00,20,5),
                                                       ("fire",100.00,18,4),
                                                       ("hands",90.00,30,2),
                                                       ("run",80.00,5,1),
                                                       ("love",150.00,33,2);
                                                       
select author_name,book_name from author join book on author.author_id = book.auther_id;
