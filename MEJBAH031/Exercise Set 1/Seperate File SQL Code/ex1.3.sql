USE ExerciseDB;

-- no salary here, so that column stays NULL
INSERT INTO Staff (StaffID, FirstName, LastName, Position, DOB)
VALUES ('S009', 'Nancy', 'Clark', 'Trainee', '2000-02-18');

SELECT * FROM Staff WHERE StaffID = 'S009';