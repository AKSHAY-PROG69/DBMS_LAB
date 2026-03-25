CREATE DATABASE grade_db;
USE grade_db;
DELIMITER //
CREATE PROCEDURE class(IN marks INT, OUT result VARCHAR(15))
BEGIN
    CASE
        WHEN marks > 100 OR marks < 0 THEN 
            SET result = 'INVALID INPUT';
        WHEN marks >= 90 THEN 
            SET result = 'S Grade';
        WHEN marks >= 80 THEN 
            SET result = 'A Grade';
        WHEN marks >= 70 THEN 
            SET result = 'B Grade';
        WHEN marks >= 60 THEN 
            SET result = 'C Grade';
        WHEN marks >= 50 THEN 
            SET result = 'D Grade';
        ELSE 
            SET result = 'F Grade';
            END CASE;
END //
DELIMITER ;
CALL class(85, @res);
SELECT @res;