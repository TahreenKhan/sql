CREATE DATABASE temp1;  /*we can write in small as well as capital letter "CREATE DATABASE"/"create database" sql accepts both. or even "CreAtE DaTaBase" as sql is case insensitive but remember the names you define must be called smilarly for that it's case sentive like for eg. here we have temp1*/ 
CREATE DATABASE temp2; 
DROP DATABASE temp1; /*dropping database means deleting databases.*/
DROP DATABASE temp2;
CREATE DATABASE College;

USE College;   /*We are going to use database named college and perform all the operations in that.*/
/*schema means design creating schema means creating and deciding design of our table.*/
 CREATE TABLE student(
	id INT PRIMARY KEY,   /* the basic meaning of primary key is that it should be different for every value.*/
    name VARCHAR(50),
    age INT NOT NULL
 );
 INSERT INTO student VALUES(1,"AMAN",26);
 INSERT INTO student VALUES(2,"SHRADDHA", 24);
 
 /*to print the whole table in output*/
 SELECT * FROM student;  /*'*' in select means include all columns however we can provide individual names of columns in it's place if we don't want all of them.*/
 SELECT * FROM myDatabase.tablename; /*when you want to call table from the different database you are not in.*/

 
 /*IF NOT EXISTS , IF EXISTS*/
 create database College;  /*This gave error, Therefore its a good practice to write if not exist while creating databases*/
 CREATE DATABASE IF NOT EXISTS College;  /*This simply gives warning that the database already exists.*/
 DROP DATABASE IF EXISTS lulu;
 
 /*print all the databases.*/
 SHOW DATABASES;
 
 /*prints all the table inside specific Databases.*/
 SHOW TABLES;
 
 /*We can also drop tables using */
DROP TABLE student;


/* Revision-1: Created timetable.*/
Create Database If Not Exists Timetable;
Use Timetable;
Create table Timetable(
	Subject_no INT PRIMARY KEY,
    Mon VARCHAR(50),
    Tues VARCHAR(50),
    Wed VARCHAR(50)
);
INSERT INTO Timetable VALUES(1, "Maths", "History", "Science");
INSERT INTO Timetable VALUES(2, "Marathi", "Hindi", "History");
INSERT INTO Timetable VALUES(3, "Geography", "Maths", "History");
INSERT INTO Timetable VALUES(4,"English","Drawing","PT");

SELECT*FROM Timetable;  

DROP DATABASE IF EXISTS college;
/*Create student table with their name and roll no.*/
Create Database Student;
USE Student;
Create table Student(
	Roll_no INT PRIMARY KEY,
	Naam VARCHAR(50)
);
INSERT INTO Student
(Naam, Roll_no)      /*Well it doesn't matter in whatever order you write it would print the final column table order in order as defined in create table. */
VALUES
('Preeti', 100),
('Rupesh',60),
('Vaibhavya', 29);

Select*From Student;


/*create a table with database xyz and table employee(Id, Name, Salary)*/
CREATE DATABASE XYZ;
USE XYZ;
CREATE TABLE EMPLOYEE(
	ID INT PRIMARY KEY,
    NAME VARCHAR(50),
    SALARY DECIMAL(10,2)  /* For Salaries we must use Decimals. 10 → total number of digits allowed (including before and after the decimal point),2 → number of digits after the decimal point So DECIMAL(10,2) can store values like:*/
);
INSERT INTO EMPLOYEE
(ID,NAME,SALARY)
VALUES
(10001,'Khan Faizal', 1200000.50),
(10002,'Dr.Abdullah Parkar', 4000000.70),
(10003,'Dr. Sajid Shaikh',2000000.60);

SELECT*FROM EMPLOYEE;

/*Create this Sample Data*/
CREATE DATABASE IF NOT EXISTS college;
USE college;
CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);


INSERT INTO student
(rollno, name, marks, grade, city)
VALUES
(101,'anil',78,'C','Pune'),
(102,'Bhumika',93,'A', 'Mumbai'),
(103,'Chetan',85,'B','Mumbai'),
(104,'Dhruv',96,'A','Delhi'),
(105,'Emanuel',12,'F','Delhi'),
(106,'Farah',82,'B','Delhi');


/*SELECT function */
SELECT*FROM student;
SELECT name, marks From student;
SELECT city from student;
SELECT DISTINCT city FROM student; /*The distinct function scraps off the duplicates*/


SELECT *
FROM student 
WHERE marks > 80 AND city='Mumbai'; /*Applied condition*/

SELECT *
FROM student
WHERE marks>75
LIMIT 3;

SELECT *
FROM student
ORDER BY marks DESC  /*We can also use ASC for arranging data in an ascending order to get the smalllest  marks above and to find the top three students from the last.*/
LIMIT 3;   /*This would give top 3 students data. */

/*Functions*/
SELECT AVG(marks)
FROM student; 

/*Group by Clause*/
SELECT city, count(rollno)   /*no of selected columns must be equal to grouping columns.*/
FROM student
GROUP BY city;

SELECT name, marks, count(rollno)
FROM student
GROUP BY name, marks;

SELECT city, AVG(marks)   
FROM student
GROUP BY city;

/*Practice Question*/
SELECT city, AVG(marks)
FROM student
GROUP BY city 
ORDER BY AVG(marks) ASC;  /*However order by is defaulted to ascending if we don't tell it what to do*/

SELECT grade, count(name)
FROM student
GROUP BY grade
ORDER BY grade;

/*HAVING Clause(defines condition) this Clause applies to groups . so instead of WHERE for groups we use having.*/
SELECT city, count(rollno)
FROM student
GROUP BY city
HAVING MAX(marks)>90;

/*order of clauses*/
SELECT city
FROM student
WHERE grade = 'A'
GROUP BY city
HAVING MAX(marks)>90
ORDER BY city ASC;

/*UPDATE*/
SET SQL_SAFE_UPDATES = 0; /*Sql prevents updation with the safe mode. thus whenever we have to update anything we must turn of this safe mode. where 1= ON, 0=off after tunring it on*/
UPDATE student
SET grade = 'O'
WHERE grade = 'A';

UPDATE student
SET marks = 35
WHERE rollno = 105;

DELETE FROM student
WHERE marks <33;

SELECT *
FROM student;


/*Foreign Keys*/

CREATE DATABASE IF NOT EXISTS School;
USE School;
CREATE TABLE Department(
	id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO Department
(id, name)
VALUES
(101, 'Adam'),
(102, 'Eve');

UPDATE Department
SET id = 103
WHERE id = 102;

CREATE TABLE TEACHER(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY(dept_id) REFERENCES Department(id)  /*connect department and teacher table throught department id.*/
    ON UPDATE CASCADE  /*If we do any changes in Department the changes must reflect in the teacher table to thus we run these type of cascade. so we usually apply cascading when using foreign key.*/
    ON DELETE CASCADE
);


INSERT INTO TEACHER
(id, name, dept_id)
VALUES
(101, 'Adam',101),
(102,'Eve',102);

SELECT * FROM Department;
SELECT * FROM Teacher;
SHOW ENGINES;
SHOW TABLES;


/*Create this Sample Data*/
CREATE DATABASE IF NOT EXISTS college;
USE college;
CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);




/*Create this Sample Data*/
CREATE DATABASE IF NOT EXISTS college;
USE college;
CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student
(rollno, name, marks, grade, city)
VALUES
(101,'anil',78,'C','Pune'),
(102,'Bhumika',93,'A', 'Mumbai'),
(103,'Chetan',85,'B','Mumbai'),
(104,'Dhruv',96,'A','Delhi'),
(105,'Emanuel',12,'F','Delhi'),
(106,'Farah',82,'B','Delhi');

SELECT * FROM student;
SELECT * FROM college.student;  /*this is also the way to print the table.*/

/*Alter*/
ALTER TABLE student
ADD COLUMN age INT;

ALTER TABLE student
DROP COLUMN age;

ALTER TABLE student  /*once we start alteration part we can alter as many things as we want. but it considers every thing in one alter section in one go. thus if you have already changed something in that you would get error as we have already altered things and the earlier one no longer exist thats why it's safe to use different alters for different changes but if you be careful enough you can do everything in one go.*/
RENAME to students, 
CHANGE COLUMN age Ages VARCHAR(20),  /*we can rename and change datatype at the same time*/
MODIFY Ages INT ; /*here we rename and change datatype at the same time*/ 

/*Sample data*/
CREATE DATABASE practice;
USE practice;
CREATE TABLE kids(
	ID INT PRIMARY KEY,
    Name VARCHAR(50)
);
INSERT INTO kids
(ID,Name)
VALUE
(101,'Saaduchibil'),
(102,'Daenery'),
(103,'Dracaris'),
(104,'Sansa'),
(105, 'LuluMall');

SELECT * FROM kids;

ALTER TABLE kids
ADD COLUMN max_age INT NOT NULL DEFAULT 19,
MODIFY max_age VARCHAR(2),
/*CHANGE COLUMN max_age kids_age ;*/  /*it did not change because as a default we have already defined it as int. thus it throws an error*/
DROP COLUMN max_age,
RENAME TO stu;

/*truncate - deletes data in the table, drop - deletes the whole table. */
TRUNCATE TABLE kids; /*deleted data inside the table but still table exist.*/

/*Sample data*/
CREATE DATABASE IF NOT EXISTS sample_data;
USE sample_data;
CREATE TABLE student(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    Grade VARCHAR(1)
);
INSERT INTO student
(id, name , Grade)
VALUES
(1,'Gigi Hadid','A'),
(2,'Bella','B'),
(3,'Rustogi','C'),
(4,'Saad','A');

SELECT * FROM student;

ALTER TABLE student
RENAME COLUMN name TO full_name;
/*ADD COLUMN marks INT NOT NULL DEFAUlT 35; Running it separately gives error as i already changed the name in the same alter table. to full name and it can't find name here. thus for this change new alter table is require.*/

ALTER TABLE student
ADD COLUMN marks INT NOT NULL DEFAULT 35;

SET SQL_SAFE_UPDATES = 0;
UPDATE student
SET marks = case id
	WHEN 1 THEN 92
    WHEN 2 THEN 80
    WHEN 4 THEN 79
    ELSE marks
END;

/*delete all students who scored marks less then 80*/
DELETE FROM student
WHERE marks <80;

ALTER TABLE student
DROP COLUMN Grade;


/*join*/
/*Sample Data*/
CREATE DATABASE learn_join;
USE learn_join;
CREATE TABLE Railway(
	id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO Railway (id, name) 
VALUES
(101, 'Amit'),
(102,'Rohit'),
(103, 'Rishika'),
(104,'Hazarimal');

SELECT * FROM Railway;

CREATE TABLE hospital(
	id INT PRIMARY KEY,
    Age INT NOT NULL
); 

INSERT INTO hospital (id , Age)
VALUES
(101,24),
(102,36),
(104,20),
(103,32);

SELECT * FROM hospital;

/*Lets Join*/  /*we can also use alias name. means nakli naam in the join*/
/*Join type 1 : Inner join*/
SELECT *
FROM Railway  /*alias version ; from railway as r*/
INNER JOIN hospital /*alias version ; inner join hospital as h*/
ON Railway.id = hospital.id ;/*alias version; r.id=h.id*/

/*left join*/
SELECT * 
FROM Railway as r
LEFT JOIN hospital as h
ON r.id = h.id;

/*right join*/
SELECT * 
FROM Railway as r
RIGHT JOIN hospital as h
ON r.id = h.id;

/*Full join*/
/*just join left and right using UNIOUN */
SELECT * 
FROM Railway as r
LEFT JOIN hospital as h
ON r.id = h.id
UNION
SELECT * 
FROM Railway as r
RIGHT JOIN hospital as h
ON r.id = h.id;

/*Write SQL commands to explain the right exclusive join.*/   
SELECT *
FROM Railway
LEFT JOIN hospital
ON Railway.id=hospital.id
WHERE hospital.id IS NULL;   /*we got here empty because our all data matches and there is nothing on the left side which is not in the right side so when it exclude right table along with it's common so theres nothign unique left. so we got empty table*/

/*self join*/
CREATE TABLE employee(
		id INT PRIMARY KEY,
        name VARCHAR(50),
        manager_id INT
);
INSERT INTO employee(id, name, manager_id)
VALUES
(101,'Adam',103),
(102,'bob',104),
(103,'casey',NULL),
(104,'Donald',103);

SELECT * FROM employee;

SELECT a.name as manager_name, b.name     /*name of b table prints first as it reads from right to left. */
FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

/*Union  , it's like set it removes the duplicates from the table*/
SELECT name FROM employee
UNION
SELECT name FROM employee;

/*UNION ALL- this gives all the values even the reapeated once.*/
SELECT name FROM employee
UNION ALL
SELECT name FROM employee;


/*Sub-queries*/
CREATE DATABASE IF NOT EXISTS subqueries; 
USE subqueries;
CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student
(rollno, name, marks, grade, city)
VALUES
(101,'anil',78,'C','Pune'),
(102,'Bhumika',93,'A', 'Mumbai'),
(103,'Chetan',85,'B','Mumbai'),
(104,'Dhruv',96,'A','Delhi'),
(105,'Emanuel',12,'F','Delhi'),
(106,'Farah',82,'B','Delhi');

SELECT * FROM student;

SELECT AVG(marks)
FROM student;

SELECT name, marks
FROM student
/*WHERE marks>74.3333; */  /*can't directly use avg(marks) as WHERE is row by row function and avg is group level function*/
WHERE marks>(SELECT AVG(marks) 
FROM student);

SELECT name , rollno
FROM student
WHERE   rollno%2=0;    /*yes this is the way but it must be done using sub queries.*/

SELECT name,rollno
FROM student
WHERE rollno IN(SELECT rollno
FROM student
WHERE rollno%2=0);


SELECT MAX(marks)
FROM (SELECT* FROM student WHERE city='Delhi') AS temp;   /*but there are better options than this.*/

/*MySQL views - if we want teacher to view only the required data and hide data like city as she doesn't need to know that. instead of select as we have to display that data.*/
/*It creates another table as view1 and stores data there and does not affect our acctual data and databases.*/
CREATE VIEW view1 AS
SELECT rollno, name FROM student;

SELECT * FROM view1;

DROP VIEW view1; /*We can drop view too*/























 
