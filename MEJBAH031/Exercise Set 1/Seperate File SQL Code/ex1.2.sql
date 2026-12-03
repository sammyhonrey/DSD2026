USE ExerciseDB;

-- five staff members, one INSERT statement
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Sarah',   'Johnson',  'Analyst',   42000.00, '1988-03-10'),
    ('S003', 'Michael', 'Brown',    'Developer', 38000.00, '1985-07-22'),
    ('S004', 'Emily',   'Davis',    'Analyst',   41000.00, '1990-11-05'),
    ('S005', 'David',   'Wilson',   'Developer', 39000.00, '1983-01-30'),
    ('S006', 'Lisa',    'Anderson', 'Manager',   55000.00, '1979-09-14');

SELECT * FROM Staff ORDER BY StaffID;