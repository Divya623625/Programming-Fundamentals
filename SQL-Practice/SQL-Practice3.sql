CREATE DATABASE IF NOT EXISTS college;

USE college;

CREATE TABLE teacher(
id INT PRIMARY KEY,
name VARCHAR(20),
subject varchar(20),
salary INT
);

INSERT  INTO teacher
(id, name, subject, salary)
VALUES
(23, "ajay", "math", 50000),
(47, "bharat", "english", 60000),
(18, "chethan", "chemistry", 45000),
(9, "divya", "physics", 75000);

SELECT * FROM teacher;

SELECT * FROM teacher 
WHERE salary > 55000;

ALTER TABLE teacher
CHANGE COLUMN salary ctc INT;

UPDATE teacher 
SET ctc = ctc + ctc * 0.25;

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE teacher
ADD COLUMN city VARCHAR(50) DEFAULT "Gurgaon";

ALTER TABLE teacher
DROP COLUMN ctc;

CREATE TABLE Students(
rollno INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(30),
marks INT
);

INSERT INTO Students
(rollno, name, city, marks)
VALUES
(110, "adam", "Delhi", 76),
(108, "bob", "mumbai", 65),
(124, "casey", "Pune", 94),
(112, "duke", "Pune", 80);

SELECT * FROM students;

SELECT * FROM students
WHERE marks > 75;

SELECT DISTINCT city
FROM students;

SELECT city
FROM students
GROUP BY city;

SELECT city, max(marks)
FROM students
GROUP BY city;

SELECT avg(marks)
FROM students;

ALTER TABLE students
ADD column grade VARCHAR(2);

UPDATE students
SET grade = "A"
WHERE marks >= 70 and marks < 80;

UPDATE students
SET grade = "B"
WHERE marks >= 60 and marks < 70;

UPDATE students
SET grade = "O"
WHERE marks >= 80;

CREATE DATABASE company;

USE company;

CREATE TABLE employee(
EmpID INT PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Department VARCHAR(50),
Salary INT,
HireDate DATE
);

INSERT INTO Employee VALUES
(101,'Alice','Johnson','IT',6500,'2020-03-15'),
(102,'Mark','Rivera','HR',4800,'2019-07-22'),
(103,'Sophia','Lee','Finance',7200,'2021-01-10'),
(104,'Daniel','Kim','IT',5800,'2018-11-05'),
(105,'Emma','Brown','Marketing',5300,'2022-04-18'),
(106,'Liam','Patel','Finance',6900,'2020-09-29'),
(107,'Olivia','Garcia','HR',4600,'2017-06-30'),
(108,'Noah','Thompson','IT',7500,'2023-02-12'),
(109,'Ava','Martinez','Marketing',5100,'2019-12-02'),
(110,'Ethan','Davis','Finance',8000,'2016-05-14');

 
SELECT * FROM EMPLOYEE;

SELECT FirstName, LastName, Salary FROM Employee;

SELECT * FROM EMPLOYEE WHERE Department = 'IT';

SELECT * FROM EMPLOYEE WHERE Salary > 6000;

SELECT * FROM Employee ORDER BY HireDate DESC;

SELECT distinct DEPARTMENT FROM Employee;

SELECT * FROM EMPLOYEE WHERE FIRSTNAME LIKE 'A%';

SELECT * FROM EMPLOYEE WHERE Salary BETWEEN 4000 and 7000;

SELECT AVG(Salary) AS AverageSalary FROM Employee;

SELECT Department, Count(*) AS NumEmployees
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 2;
