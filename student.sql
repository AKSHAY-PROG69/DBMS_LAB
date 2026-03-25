create database student_database;
use student_database;
CREATE TABLE Student(id INT PRIMARY KEY,name VARCHAR(50),dept VARCHAR(20));
CREATE TABLE Course(id INT,course VARCHAR(50));
INSERT INTO Student VALUES
(1,'Arun','CSE'),
(2,'Ravi','IT'),
(3,'Kiran','CSE');

INSERT INTO Course VALUES
(1,'DBMS'),
(2,'Networks'),
(3,'OS');

SELECT name, course FROM Student, Course WHERE Student.id = Course.id AND dept = 'CSE';# without optimize
SELECT name, course FROM (SELECT * FROM Student WHERE dept='CSE') S JOIN Course C ON S.id = C.id;#with optimize






