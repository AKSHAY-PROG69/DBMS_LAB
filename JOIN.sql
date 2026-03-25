create database student_data;
use student_data;
create table student_inf(sid int(10),sname VARCHAR(20),dept varchar(20));
create table student_in(sid int(10),subjects VARCHAR(20),marks int(20));
insert into student_inf VALUES(1,'akshay','eee'),(2,'raja','ece'),(3,'guna','cse');
insert into student_in VALUES(1,'DBMS',100),(2,'DBMS',99),(3,'DBMS',89);
SELECT sname, marks FROM student_inf INNER JOIN student_in ON student_inf.sid = student_in.sid;
SELECT sname, subjects, marks FROM student_inf S LEFT JOIN student_in M ON S.sid = M.sid;
SELECT sname, subjects, marks FROM student_inf S RIGHT JOIN student_in M ON S.sid = M.sid;
