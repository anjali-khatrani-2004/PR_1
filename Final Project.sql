CREATE DATABASE collegedb;
USE collegedb;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com','2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com','1999-05-25', '2021-08-01');

 SELECT * FROM Students;

 CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

SELECT * FROM Courses;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);

SELECT * FROM Instructors;

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    Studentid INT,
    Courseid INT,
     EnrollmentDate DATE
);

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

SELECT * FROM Enrollments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

SELECT * FROM Departments;

INSERT INTO Students
VALUES (3, 'Rahul', 'Shah', 'rahul@email.com',
'2001-06-15', '2023-08-01');

SELECT * FROM Students;

UPDATE Students
SET FirstName = 'Rohan'
WHERE StudentID = 3;

DELETE FROM Students
WHERE StudentID = 3;

INSERT INTO Courses
VALUES (103, 'Python', 1, 4);

SELECT * FROM Courses;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 103;

DELETE FROM Courses
WHERE CourseID = 103;

INSERT INTO Instructors
VALUES (3, 'Amit', 'Patel', 'amit@univ.com', 1);

SELECT * FROM Instructors;

UPDATE Instructors
SET FirstName = 'Arjun'
WHERE InstructorID = 3;

DELETE FROM Instructors
WHERE InstructorID = 3;

INSERT INTO Enrollments
VALUES (3, 1, 102, '2023-08-01');

SELECT * FROM Enrollments;

UPDATE Enrollments
SET CourseID = 102
WHERE EnrollmentID = 3;

DELETE FROM Enrollments
WHERE EnrollmentID = 3;

INSERT INTO Departments
VALUES (3, 'Commerce');

SELECT * FROM Departments;

UPDATE Departments
SET DepartmentName = 'Business'
WHERE DepartmentID = 3;

DELETE FROM Departments
WHERE DepartmentID = 3;

SELECT *
FROM Enrollments
WHERE YEAR(EnrollmentDate) > 2022;

SELECT Courses.* FROM Courses
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT
    Courses.CourseName,
    COUNT(Enrollments.StudentID) AS TotalStudents
FROM Courses
INNER JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseID, Courses.CourseName
HAVING COUNT(Enrollments.StudentID) > 5;

SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName IN
('Introduction to SQL', 'Data Structures')
GROUP BY Students.StudentID,
         Students.FirstName,
         Students.LastName
HAVING COUNT(DISTINCT Courses.CourseID) = 2;

SELECT DISTINCT
    Students.StudentID,
    Students.FirstName,
    Students.LastName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName IN
('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);

UPDATE Instructors
SET Salary = 50000
WHERE InstructorID = 1;

UPDATE Instructors
SET Salary = 60000
WHERE InstructorID = 2;

SELECT MAX(Instructors.Salary) AS MaximumSalary
FROM Instructors
INNER JOIN Departments
ON Instructors.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Computer Science';

SELECT Departments.DepartmentName,
COUNT(DISTINCT Enrollments.StudentID) AS TotalStudents
FROM Departments
LEFT JOIN Courses
ON Departments.DepartmentID = Courses.DepartmentID
LEFT JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Departments.DepartmentID,
         Departments.DepartmentName;

SELECT
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;

SELECT
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
LEFT JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;

SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
    )
);

SELECT
    StudentID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentID
    ) AS RunningTotal
FROM Enrollments;

SELECT
    StudentID,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Enrollments;













 