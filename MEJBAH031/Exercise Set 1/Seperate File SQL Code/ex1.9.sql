USE ExerciseDB;

-- candidates go into a holding table first
DROP TABLE IF EXISTS NewHire;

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

-- only insert when the salary is 20000-60000 and the id is still free
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM NewHire
WHERE Salary BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff s WHERE s.StaffID = NewHire.StaffID);

SELECT ROW_COUNT() AS accepted;

-- mark who got in and who was rejected
UPDATE NewHire n
SET Decision = CASE
    WHEN EXISTS (SELECT 1 FROM Staff s
                 WHERE s.StaffID = n.StaffID
                   AND s.Salary = n.Salary
                   AND s.Position = n.Position) THEN 'ACCEPTED'
    ELSE 'REJECTED'
END;

SELECT * FROM NewHire ORDER BY StaffID;