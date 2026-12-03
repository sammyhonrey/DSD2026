USE ExerciseDB;

DROP TABLE IF EXISTS Bench;

CREATE TABLE Bench (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val INT NOT NULL
);

-- one row, one statement
TRUNCATE TABLE Bench;
SET @t1 = NOW(6);
INSERT INTO Bench (Val) VALUES (1);
SET @single = TIMEDIFF(NOW(6), @t1);

SELECT @single AS single_insert;

-- 500 rows in one statement
TRUNCATE TABLE Bench;
SET @t2 = NOW(6);
INSERT INTO Bench (Val)
WITH RECURSIVE seq(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 500
)
SELECT n FROM seq;
SET @bulk = TIMEDIFF(NOW(6), @t2);

SELECT @bulk AS bulk_insert, COUNT(*) AS rows_in_table FROM Bench;

-- same 500 rows, but 500 separate inserts
DROP PROCEDURE IF EXISTS LoopInsert;
DELIMITER $$
CREATE PROCEDURE LoopInsert()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500 DO
        INSERT INTO Bench (Val) VALUES (i);
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

TRUNCATE TABLE Bench;
SET @t3 = NOW(6);
CALL LoopInsert();
SET @loop = TIMEDIFF(NOW(6), @t3);

SELECT @loop AS loop_insert, COUNT(*) AS rows_in_table FROM Bench;

-- all three times together
SELECT 'single insert' AS method, @single AS time_used
UNION ALL
SELECT '500 rows, one insert', @bulk
UNION ALL
SELECT '500 rows, 500 inserts', @loop;