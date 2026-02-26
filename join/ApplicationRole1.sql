-- 1
SELECT d.Name AS Department, f.Name AS Faculty
FROM Departments d
JOIN Faculties f ON d.FacultyId = f.Id;

-- 2
SELECT g.Name AS GroupName, f.Name AS Faculty
FROM Groups g
JOIN Departments d ON g.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id;

-- 3
SELECT t.Surname, d.Name AS Department
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id;

-- 4
SELECT t.Surname, f.Name AS Faculty
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id;

-- 5
SELECT g.Name, g.Year, f.Name AS Faculty
FROM Groups g
JOIN Departments d ON g.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id;

-- 6
SELECT t.Surname, d.Name AS Department
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
WHERE t.IsProfessor = 1;

-- 7
SELECT t.Surname, f.Name AS Faculty
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id
WHERE t.IsAssistant = 1;

-- 8
SELECT f.Name, COUNT(g.Id) AS GroupCount
FROM Faculties f
LEFT JOIN Departments d ON d.FacultyId = f.Id
LEFT JOIN Groups g ON g.DepartmentId = d.Id
GROUP BY f.Name;

-- 9
SELECT d.Name, COUNT(t.Id) AS TeacherCount
FROM Departments d
LEFT JOIN Teachers t ON t.DepartmentId = d.Id
GROUP BY d.Name;

-- 10
SELECT t.Surname, d.Name AS Department
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
WHERE t.EmploymentDate > '2010-01-01';

-- 11
SELECT f.Name
FROM Faculties f
LEFT JOIN Departments d ON d.FacultyId = f.Id
LEFT JOIN Groups g ON g.DepartmentId = d.Id
GROUP BY f.Name;

-- 12
SELECT d.Name
FROM Departments d
LEFT JOIN Teachers t ON t.DepartmentId = d.Id
WHERE t.Id IS NULL;

-- 13
SELECT t.Surname, g.Name AS GroupName
FROM Teachers t
LEFT JOIN Groups g ON g.DepartmentId = t.DepartmentId;

-- 14
SELECT t.Surname
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id
WHERE t.Salary > (
    SELECT AVG(t2.Salary)
    FROM Teachers t2
    JOIN Departments d2 ON t2.DepartmentId = d2.Id
    WHERE d2.FacultyId = d.FacultyId
);

-- 15
SELECT f.Name
FROM Faculties f
JOIN Departments d ON d.FacultyId = f.Id
GROUP BY f.Name
HAVING SUM(d.Financing) > 100000;