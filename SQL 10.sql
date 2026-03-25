CREATE DATABASE age_db;
USE age_db;
DELIMITER //
CREATE PROCEDURE agecategory(IN age INT, OUT result VARCHAR(15))
BEGIN
    IF age >= 0 AND age <= 14 THEN
        SET result = 'CHILDREN';
    ELSEIF age >= 15 AND age <= 24 THEN
        SET result = 'ADULTS';
    ELSEIF age >= 25 AND age <= 45 THEN
        SET result = 'MIDDLE AGED';
    ELSE
        SET result = 'SENIOR CITIZEN';
    END IF;
END //
DELIMITER ;
CALL agecategory(20, @res);
SELECT @res;