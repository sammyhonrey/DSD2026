USE ExerciseDB;

DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    DeptID   VARCHAR(10) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE,
    Location VARCHAR(50) DEFAULT 'Head Office'
);

INSERT INTO Department (DeptID, DeptName, Location)
VALUES ('D01', 'Human Resources', 'Head Office'),
       ('D02', 'IT', 'Building B'),
       ('D03', 'Finance', 'Head Office');

-- connect Staff to Department, the department rows must exist first
ALTER TABLE Staff
    ADD COLUMN DeptID VARCHAR(10),
    ADD CONSTRAINT fk_staff_dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID);

UPDATE Staff SET DeptID = 'D01' WHERE StaffID IN ('S001', 'S006');
UPDATE Staff SET DeptID = 'D02' WHERE StaffID IN ('S003', 'S005');
UPDATE Staff SET DeptID = 'D03' WHERE StaffID IN ('S002', 'S004');

-- new department together with a new staff member in it
INSERT INTO Department (DeptID, DeptName, Location)
VALUES ('D04', 'Support', 'Building C');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES ('S010', 'Robert', 'Taylor', 'Support Officer', 32000.00, '1992-08-19', 'D04');

-- this one would fail with ERROR 1452 because D99 does not exist
-- INSERT INTO Staff (StaffID, FirstName, LastName, DeptID)
-- VALUES ('S999', 'Ghost', 'Worker', 'D99');

SELECT s.StaffID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName,
       s.Position, d.DeptName, d.Location
FROM Staff s
LEFT JOIN Department d ON s.DeptID = d.DeptID
ORDER BY s.StaffID;