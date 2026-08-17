create database placement;
use placement;
create table student (
name VARCHAR(30) NOT NULL,
id int PRIMARY KEY,
branch varchar(30) NOT NULL,
cgpa decimal(3,2),
year int
);
insert into student 
values
('swathi',123,'AiMl',9.22,'2026'),
('mrudhula',124,'ECE',9.5,'2029'),
('sirisha',125,'EEE',9.4,'2028'),
('rajani',126,'ECE',9.98,'2021');
select * from student;
select name from student where branch='aiml';
select name,cgpa from student where cgpa>8.5;
select * from student order by cgpa Desc;/*sorting using order by*/
select * from student order by cgpa Asc;
select name from student where cgpa=(select max(cgpa) from student);
select avg(cgpa) from student;
select count(branch) as studentcount,branch  from student group by branch;
