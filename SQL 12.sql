DELIMITER //
CREATE PROCEDURE evenn()
BEGIN
    DECLARE i INT;
    SET i = 1;
	myloop: LOOP
        IF i > 10 THEN
            LEAVE myloop;
        END IF;
			IF i % 2 = 0 THEN
            SELECT i AS Even_Number;
        END IF;
		SET i = i + 1;
    END LOOP myloop;
END //
DELIMITER ;
CALL evenn(10);