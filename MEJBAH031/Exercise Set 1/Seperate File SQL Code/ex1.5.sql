USE ExerciseDB;

DROP TABLE IF EXISTS HighEarners;

CREATE TABLE HighEarners (
    StaffID  VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100),
    Position VARCHAR(50),
    Salary   DECIMAL(10,2)
);

-- copy the staff who earn 35000 or more into the new table
INSERT INTO HighEarners (StaffID, FullName, Position, Salary)
SELECT StaffID, CONCAT(FirstName, ' ', LastName), Position, Salary
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners ORDER BY Salary DESC;

SELECT COUNT(*) AS high_earners FROM HighEarners;