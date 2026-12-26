-- =========================================
-- UNIVERSITY COURSE MANAGEMENT SYSTEM
-- Database: MySQL 8.0
-- =========================================

CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

-- =========================================
-- 1. CREATE TABLES
-- =========================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
);

-- =========================================
-- 2. INSERT SAMPLE DATA
-- =========================================

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology');

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2004-05-12', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2003-09-20', '2021-08-01'),
(3, 'Rahul', 'Shah', 'rahul@email.com', '2005-02-10', '2023-07-15'),
(4, 'Priya', 'Patel', 'priya@email.com', '2004-11-25', '2022-08-10'),
(5, 'Amit', 'Verma', 'amit@email.com', '2003-04-18', '2021-07-20'),
(6, 'Neha', 'Mehta', 'neha@email.com', '2005-06-30', '2024-08-01'),
(7, 'Arjun', 'Rao', 'arjun@email.com', '2004-01-15', '2022-07-25'),
(8, 'Riya', 'Desai', 'riya@email.com', '2003-12-05', '2021-08-05'),
(9, 'Karan', 'Joshi', 'karan@email.com', '2005-03-22', '2023-08-12'),
(10, 'Ananya', 'Iyer', 'ananya@email.com', '2004-07-14', '2022-08-15'),
(11, 'Dev', 'Kapoor', 'dev@email.com', '2003-10-09', '2021-07-18'),
(12, 'Meera', 'Nair', 'meera@email.com', '2005-08-17', '2025-08-01');

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice@univ.com', 1, 75000),
(2, 'Bob', 'Lee', 'bob@univ.com', 2, 68000),
(3, 'David', 'Miller', 'david@univ.com', 1, 85000),
(4, 'Sara', 'Khan', 'sara@univ.com', 3, 72000);

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 1, 4),
(103, 'Calculus', 2, 4),
(104, 'Linear Algebra', 2, 3),
(105, 'Database Management', 3, 4);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 101, '2021-08-01'),
(3, 3, 101, '2023-07-15'),
(4, 4, 101, '2022-08-10'),
(5, 5, 101, '2021-07-20'),
(6, 6, 101, '2024-08-01'),
(7, 7, 101, '2022-07-25'),
(8, 8, 101, '2021-08-05'),
(9, 9, 101, '2023-08-12'),
(10, 10, 101, '2022-08-15'),
(11, 11, 101, '2021-07-18'),
(12, 12, 101, '2025-08-01'),

(13, 1, 102, '2022-08-02'),
(14, 2, 102, '2021-08-02'),
(15, 3, 102, '2023-07-16'),
(16, 4, 102, '2022-08-11'),
(17, 5, 102, '2021-07-21'),
(18, 6, 102, '2024-08-02'),
(19, 7, 102, '2022-07-26'),
(20, 8, 102, '2021-08-06'),
(21, 9, 102, '2023-08-13'),
(22, 10, 102, '2022-08-16'),
(23, 11, 102, '2021-07-19'),

(24, 1, 103, '2022-08-03'),
(25, 3, 103, '2023-07-17'),
(26, 5, 104, '2021-07-22'),
(27, 7, 104, '2022-07-27'),
(28, 9, 105, '2023-08-14'),
(29, 12, 105, '2025-08-02');

-- =========================================
-- 3. DISPLAY ALL TABLES
-- =========================================

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

-- =========================================
-- 4. CRUD OPERATIONS
-- =========================================

-- CREATE: Insert a new student
INSERT INTO Students
VALUES (20, 'Rohan', 'Malik', 'rohan@email.com',
        '2004-04-10', '2025-08-01');

-- READ: Display students
SELECT * FROM Students;

-- UPDATE: Change a student's email
UPDATE Students
SET Email = 'johnnew@email.com'
WHERE StudentID = 1;

-- DELETE: Delete the temporary student
DELETE FROM Students
WHERE StudentID = 20;

-- CRUD operations for Courses
INSERT INTO Courses VALUES (106, 'Python Programming', 1, 3);
SELECT * FROM Courses;

UPDATE Courses
SET Credits = 4
WHERE CourseID = 106;

DELETE FROM Courses
WHERE CourseID = 106;

-- CRUD operations for Instructors
INSERT INTO Instructors
VALUES (5, 'Peter', 'Brown', 'peter@univ.com', 1, 70000);

SELECT * FROM Instructors;

UPDATE Instructors
SET Salary = 76000
WHERE InstructorID = 5;

DELETE FROM Instructors
WHERE InstructorID = 5;

-- CRUD operations for Enrollments
INSERT INTO Enrollments
VALUES (30, 12, 103, '2025-08-05');

SELECT * FROM Enrollments;

UPDATE Enrollments
SET CourseID = 104
WHERE EnrollmentID = 30;

DELETE FROM Enrollments
WHERE EnrollmentID = 30;

-- CRUD operations for Departments
INSERT INTO Departments
VALUES (4, 'Physics');

SELECT * FROM Departments;

UPDATE Departments
SET DepartmentName = 'Applied Physics'
WHERE DepartmentID = 4;

DELETE FROM Departments
WHERE DepartmentID = 4;

-- =========================================
-- 5. QUERY 2
-- Students enrolled after 2022
-- =========================================

SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- =========================================
-- 6. QUERY 3
-- Mathematics department courses, maximum 5
-- =========================================

SELECT c.*
FROM Courses c
JOIN Departments d
ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- =========================================
-- 7. QUERY 4
-- Number of students in each course
-- Show courses having more than 5 students
-- =========================================

SELECT
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;

-- =========================================
-- 8. QUERY 5
-- Students enrolled in BOTH SQL and Data Structures
-- =========================================

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- =========================================
-- 9. QUERY 6
-- Students enrolled in EITHER course
-- =========================================

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- =========================================
-- 10. QUERY 7
-- Average credits of all courses
-- =========================================

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- =========================================
-- 11. QUERY 8
-- Maximum instructor salary in Computer Science
-- =========================================

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- =========================================
-- 12. QUERY 9
-- Number of students enrolled in each department
-- =========================================

SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c
ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- =========================================
-- 13. QUERY 10
-- INNER JOIN: Students and their courses
-- =========================================

SELECT
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- =========================================
-- 14. QUERY 11
-- LEFT JOIN: All students and their courses
-- =========================================

SELECT
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

-- =========================================
-- 15. QUERY 12
-- Students enrolled in courses having more than 10 students
-- =========================================

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

-- =========================================
-- 16. QUERY 13
-- Extract year from EnrollmentDate
-- =========================================

SELECT
    StudentID,
    CourseID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;

-- =========================================
-- 17. QUERY 14
-- Combine instructor first and last name
-- =========================================

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

-- =========================================
-- 18. QUERY 15
-- Running total of student enrollments
-- =========================================

SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS RunningTotal
FROM Enrollments;

-- =========================================
-- 19. QUERY 16
-- Label students as Senior or Junior
-- =========================================

SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students;