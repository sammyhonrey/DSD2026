USE ExerciseDB;

-- columns are not in table order, the values just have to follow the column list
INSERT INTO Staff (LastName, StaffID, FirstName, Position, DOB, Salary)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', '1991-06-20', 38000.00);

SELECT * FROM Staff WHERE StaffID = 'S008';