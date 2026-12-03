-- Exercise 1, all of it (1.1 to 1.10)

CREATE DATABASE IF NOT EXISTS ExerciseDB;
USE ExerciseDB;

DROP TABLE IF EXISTS Bench;
DROP TABLE IF EXISTS NewHire;
DROP TABLE IF EXISTS HighEarners;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Department;


-- 1.1 one record
CREATE TABLE Staff (
    StaffID   VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    Position  VARCHAR(50),
    Salary    DECIMAL(10,2),
    DOB       DATE
);

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');

SELECT * FROM Staff;


-- 1.2 five records in one statement
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Sarah',   'Johnson',  'Analyst',   42000.00, '1988-03-10'),
    ('S003', 'Michael', 'Brown',    'Developer', 38000.00, '1985-07-22'),
    ('S004', 'Emily',   'Davis',    'Analyst',   41000.00, '1990-11-05'),
    ('S005', 'David',   'Wilson',   'Developer', 39000.00, '1983-01-30'),
    ('S006', 'Lisa',    'Anderson', 'Manager',   55000.00, '1979-09-14');

SELECT * FROM Staff ORDER BY StaffID;


-- 1.3 NULL salary
INSERT INTO Staff (StaffID, FirstName, LastName, Position, DOB)
VALUES ('S009', 'Nancy', 'Clark', 'Trainee', '2000-02-18');

SELECT * FROM Staff WHERE StaffID = 'S009';


-- 1.4 different column order
INSERT INTO Staff (LastName, StaffID, FirstName, Position, DOB, Salary)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', '1991-06-20', 38000.00);

SELECT * FROM Staff WHERE StaffID = 'S008';


-- 1.5 copy the high earners
CREATE TABLE HighEarners (
    StaffID  VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100),
    Position VARCHAR(50),
    Salary   DECIMAL(10,2)
);

INSERT INTO HighEarners (StaffID, FullName, Position, Salary)
SELECT StaffID, CONCAT(FirstName, ' ', LastName), Position, Salary
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners ORDER BY Salary DESC;

SELECT COUNT(*) AS high_earners FROM HighEarners;


-- 1.6 default values
CREATE TABLE Product (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(60) NOT NULL,
    Category    VARCHAR(30) NOT NULL DEFAULT 'General',
    Price       DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    StockQty    INT NOT NULL DEFAULT 0,
    IsActive    TINYINT(1) NOT NULL DEFAULT 1,
    CreatedAt   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Product (ProductName, Price)
VALUES ('Wireless Mouse', 25.50);

INSERT INTO Product (ProductName, Category, Price, StockQty)
VALUES ('Mechanical Keyboard', 'Accessories', 79.99, 40);

INSERT INTO Product (ProductName)
VALUES ('USB-C Cable');

INSERT INTO Product (ProductName, Category, Price, StockQty, IsActive)
VALUES ('27-inch Monitor', 'Display', 229.00, 12, 0);

SELECT * FROM Product;


-- 1.7 duplicates
INSERT IGNORE INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');

SELECT ROW_COUNT() AS inserted;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S001');

SELECT ROW_COUNT() AS inserted;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 46000.00, '1980-05-15')
ON DUPLICATE KEY UPDATE Salary = 46000.00;

SELECT ROW_COUNT() AS affected;

SELECT COUNT(*) AS s001 FROM Staff WHERE StaffID = 'S001';

SELECT * FROM Staff ORDER BY StaffID;


-- 1.8 staff and department together
CREATE TABLE Department (
    DeptID   VARCHAR(10) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE,
    Location VARCHAR(50) DEFAULT 'Head Office'
);

INSERT INTO Department (DeptID, DeptName, Location)
VALUES ('D01', 'Human Resources', 'Head Office'),
       ('D02', 'IT', 'Building B'),
       ('D03', 'Finance', 'Head Office');

ALTER TABLE Staff
    ADD COLUMN DeptID VARCHAR(10),
    ADD CONSTRAINT fk_staff_dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID);

UPDATE Staff SET DeptID = 'D01' WHERE StaffID IN ('S001', 'S006');
UPDATE Staff SET DeptID = 'D02' WHERE StaffID IN ('S003', 'S005');
UPDATE Staff SET DeptID = 'D03' WHERE StaffID IN ('S002', 'S004');

INSERT INTO Department (DeptID, DeptName, Location)
VALUES ('D04', 'Support', 'Building C');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES ('S010', 'Robert', 'Taylor', 'Support Officer', 32000.00, '1992-08-19', 'D04');

-- INSERT INTO Staff (StaffID, FirstName, LastName, DeptID)
-- VALUES ('S999', 'Ghost', 'Worker', 'D99');   -- ERROR 1452, no such department

SELECT s.StaffID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName,
       s.Position, d.DeptName, d.Location
FROM Staff s
LEFT JOIN Department d ON s.DeptID = d.DeptID
ORDER BY s.StaffID;


-- 1.9 insert only if the rules are met
CREATE TABLE NewHire (
    StaffID   VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(50),
    Position  VARCHAR(50),
    Salary    DECIMAL(10,2),
    DOB       DATE,
    Decision  VARCHAR(20) DEFAULT 'PENDING'
);

INSERT INTO NewHire (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S011', 'Karen', 'White', 'Analyst', 30000.00, '1994-04-11'),
       ('S012', 'Tom', 'Harris', 'Consultant', 95000.00, '1986-12-02'),
       ('S013', 'Peter', 'Miller', 'Trainee', 18000.00, '1999-05-27'),
       ('S004', 'Emily', 'Davis', 'Analyst', 43000.00, '1990-11-05');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM NewHire
WHERE Salary BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff s WHERE s.StaffID = NewHire.StaffID);

SELECT ROW_COUNT() AS accepted;

UPDATE NewHire n
SET Decision = CASE
    WHEN EXISTS (SELECT 1 FROM Staff s
                 WHERE s.StaffID = n.StaffID
                   AND s.Salary = n.Salary
                   AND s.Position = n.Position) THEN 'ACCEPTED'
    ELSE 'REJECTED'
END;

SELECT * FROM NewHire ORDER BY StaffID;


-- 1.10 single insert vs bulk insert
CREATE TABLE Bench (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val INT NOT NULL
);

TRUNCATE TABLE Bench;
SET @t1 = NOW(6);
INSERT INTO Bench (Val) VALUES (1);
SET @single = TIMEDIFF(NOW(6), @t1);

SELECT @single AS single_insert;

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

SELECT 'single insert' AS method, @single AS time_used
UNION ALL
SELECT '500 rows, one insert', @bulk
UNION ALL
SELECT '500 rows, 500 inserts', @loop;

DROP PROCEDURE IF EXISTS LoopInsert;