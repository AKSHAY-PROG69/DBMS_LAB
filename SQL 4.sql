create database employee_database;
use employee_database;
CREATE TABLE Employee(id INT,name VARCHAR(50),salary INT);
INSERT INTO Employee VALUES
(1,'A',10000),
(2,'B',20000),
(3,'C',30000),
(4,'D',40000),
(5,'E',50000);
SELECT * FROM Employee WHERE id = 3;
explain SELECT * FROM Employee WHERE id = 3;
CREATE INDEX idx_emp_id ON Employee(id);
SELECT * FROM Employee WHERE id = 3;
EXPLAIN SELECT * FROM Employee WHERE id = 3;
DELIMITER //
Create procedure oddeve(IN number INT, OUT result varchar(5))
BEGIN
IF number%2 = 0 THEN
SET result = 'EVEN';
ELSE
SET result = 'ODD';
END IF;
SELECT result;
END //
DELIMITER ;


