CREATE DATABASE ODD_EVE;
USE ODD_EVE;
CREATE
DELIMITER //
Create procedure oddeven(IN number INT, OUT result varchar(5))
BEGIN
IF number%2 = 0 THEN
SET result = 'EVEN';
ELSE
SET result = 'ODD';
END IF;
SELECT result;
END //
DELIMITER ;
CALL oddeven(5, @result);
SELECT @result;