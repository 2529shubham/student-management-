create database STUDENTSSMANAGEMENT;
use STUDENTSSMANAGEMENT;
create table student(
student_id int primary key auto_increment,
s_name varchar (50),
gender varchar (20),
age int,
grade char (10),
math_score float ,
sci_score float,
english_score float
);
insert into student values(1,'shubham','male','19','A',90,67,87);
insert into student values(2,'dharmik','male','17','A',99,87,98);
INSERT INTO STUDENT VALUES (3,'more','Male',19,'A',90,67,87);
INSERT INTO STUDENT VALUES(4,'Rahul','Male',20,'B',78,82,75);
INSERT INTO STUDENT VALUES(5,'Priya','Female',21,'A',95,91,89);
INSERT INTO STUDENT VALUES(6,'Amit','Male',18,'C',65,70,68);
INSERT INTO STUDENT VALUES(7,'Neha','Female',20,'A',88,92,90);
INSERT INTO STUDENT VALUES(8,'Rohan','Male',19,'B',72,85,79);
INSERT INTO STUDENT VALUES(9,'Pooja','Female',21,'A',93,89,94);
INSERT INTO STUDENT VALUES(10,'Karan','Male',20,'C',60,66,71);
-- SHOWING ALL STUDENTS DETAILS
SELECT * FROM STUDENT;
-- SELECTING A AVG SCORE FROM EACH SUBJECT 
SELECT 
AVG(math_score) AS avg_math,
AVG(sci_score) AS avg_science,
AVG(english_score) AS avg_english
FROM student;
-- SELECT TOP PERFORMER FROM STUDENT 
SELECT *,
       (math_score + sci_score + english_score) AS total_score
FROM student
ORDER BY total_score DESC
LIMIT 1;
-- SELECT STUDENTS WHERE MARKS IS GREATER THEN 80
select  s_name from student where math_score > 80 and sci_score > 80 and english_score > 80;
-- SELECT AVG SCORE FROM GENDER 
SELECT 
AVG (math_score) as avg_math,
AVG (sci_score) as avg_sci,
AVG (english_score) as avg_english from student group by gender;
-- count student name by there grade 
select count(s_name) from student group by grade;
-- UPDATE A GRADE 
update student set grade = 'c' 	where student_id = 6;
update student set grade = 'B' where student_id = 5;
select * from student;

