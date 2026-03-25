DELIMITER //
CREATE PROCEDURE evenr(IN n INT)
BEGIN
    DECLARE i INT;
    SET i = 1;
    REPEAT
        IF i % 2 = 0 THEN
            SELECT i AS Even_Number;
        END IF;
        SET i = i + 1;
    UNTIL i > n
    END REPEAT;
END //
DELIMITER ;
CALL evenr(3);
