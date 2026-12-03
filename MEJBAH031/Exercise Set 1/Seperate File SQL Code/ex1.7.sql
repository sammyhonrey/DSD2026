USE ExerciseDB;

-- S001 is already there, a normal insert would give
-- ERROR 1062 Duplicate entry 'S001' for key 'PRIMARY'

-- 1. insert ignore just skips the duplicate
INSERT IGNORE INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');

SELECT ROW_COUNT() AS inserted;

-- 2. insert only when the id is not used yet
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S001');

SELECT ROW_COUNT() AS inserted;

-- 3. on duplicate key update keeps the row and only changes the salary
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 46000.00, '1980-05-15')
ON DUPLICATE KEY UPDATE Salary = 46000.00;

SELECT ROW_COUNT() AS affected;

-- still only one S001
SELECT COUNT(*) AS s001 FROM Staff WHERE StaffID = 'S001';

SELECT * FROM Staff ORDER BY StaffID;