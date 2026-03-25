DELIMITER //
CREATE PROCEDURE evennum(IN n INT)
BEGIN
    DECLARE i INT;
    SET i = 1;
	WHILE i <= n DO
        IF i % 2 = 0 THEN
            SELECT i AS Even_Number;
        END IF;
		SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL evennum(10);