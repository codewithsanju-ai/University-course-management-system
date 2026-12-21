
----------database creation-----------
CREATE DATABASE universitydb;
use universitydb;
-- =====================================================================
-- SECTION 1 : CREATE TABLES
-- =====================================================================

CREATE TABLE Students (
    StudentID      INT PRIMARY KEY,
    FirstName      VARCHAR(50),
    LastName       VARCHAR(50),
    Email          VARCHAR(100) UNIQUE NOT NULL,
    BirthDate      DATE,
    EnrollmentDate DATE
);

CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Courses (
    CourseID     INT PRIMARY KEY,
    CourseName   VARCHAR(100),
    DepartmentID INT,
    Credits      INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName    VARCHAR(50),
    LastName     VARCHAR(50),
    Email        VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY,
    StudentID      INT,
    CourseID       INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);


-- =====================================================================
-- SECTION 2 : INSERT DATA
-- =====================================================================

-- 15 Departments
INSERT INTO Departments VALUES
(1,  'Computer Science'),
(2,  'Mathematics'),
(3,  'Physics'),
(4,  'Chemistry'),
(5,  'English'),
(6,  'Biology'),
(7,  'Economics'),
(8,  'History'),
(9,  'Commerce'),
(10, 'Statistics'),
(11, 'Electronics'),
(12, 'Mechanical'),
(13, 'Civil'),
(14, 'Psychology'),
(15, 'Philosophy');

-- 15 Students
INSERT INTO Students VALUES
(1,  'John',   'Doe',    'john.doe@email.com',     '2000-01-15', '2022-08-01'),
(2,  'Jane',   'Smith',  'jane.smith@email.com',   '1999-05-25', '2021-08-01'),
(3,  'Ravi',   'Patel',  'ravi.patel@email.com',   '2001-03-10', '2023-08-01'),
(4,  'Priya',  'Sharma', 'priya.sharma@email.com', '1998-11-30', '2020-08-01'),
(5,  'Amit',   'Verma',  'amit.verma@email.com',   '2002-07-18', '2024-08-01'),
(6,  'Neha',   'Gupta',  'neha.gupta@email.com',   '2001-02-14', '2023-08-01'),
(7,  'Karan',  'Mehta',  'karan.mehta@email.com',  '2000-09-09', '2022-08-01'),
(8,  'Sneha',  'Joshi',  'sneha.joshi@email.com',  '2002-04-21', '2024-08-01'),
(9,  'Rahul',  'Singh',  'rahul.singh@email.com',  '1999-12-05', '2021-08-01'),
(10, 'Pooja',  'Desai',  'pooja.desai@email.com',  '2001-06-17', '2023-08-01'),
(11, 'Vikram', 'Shah',   'vikram.shah@email.com',  '2000-10-27', '2022-08-01'),
(12, 'Anjali', 'Rao',    'anjali.rao@email.com',   '2001-08-12', '2023-08-01'),
(13, 'Manish', 'Yadav',  'manish.yadav@email.com', '2000-04-03', '2022-08-01'),
(14, 'Divya',  'Nair',   'divya.nair@email.com',   '2002-01-29', '2024-08-01'),
(15, 'Rohan',  'Kapoor', 'rohan.kapoor@email.com', '1999-09-19', '2021-08-01');

-- 15 Courses
INSERT INTO Courses VALUES
(101, 'Introduction to SQL',        1,  3),
(102, 'Data Structures',            2,  4),
(103, 'Calculus',                   2,  4),
(104, 'Linear Algebra',             2,  3),
(105, 'Physics Basics',             3,  4),
(106, 'Organic Chemistry',          4,  3),
(107, 'English Literature',         5,  2),
(108, 'Genetics',                   6,  4),
(109, 'Microeconomics',             7,  3),
(110, 'World History',              8,  2),
(111, 'Accounting Basics',          9,  3),
(112, 'Probability and Statistics', 10, 4),
(113, 'Digital Electronics',        11, 4),
(114, 'Thermodynamics',             12, 4),
(115, 'Structural Engineering',     13, 3);

-- 15 Instructors  (Salary ke bina, kyunki Salary baad me ALTER se aayega)
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID) VALUES
(1,  'Alice',  'Johnson',   'alice.johnson@univ.com',   1),
(2,  'Bob',    'Lee',       'bob.lee@univ.com',         2),
(3,  'Carol',  'White',     'carol.white@univ.com',     1),
(4,  'David',  'Brown',     'david.brown@univ.com',     3),
(5,  'Emma',   'Davis',     'emma.davis@univ.com',      4),
(6,  'Frank',  'Miller',    'frank.miller@univ.com',    5),
(7,  'Grace',  'Taylor',    'grace.taylor@univ.com',    6),
(8,  'Henry',  'Clark',     'henry.clark@univ.com',     7),
(9,  'Isha',   'Kapoor',    'isha.kapoor@univ.com',     8),
(10, 'Jack',   'Wilson',    'jack.wilson@univ.com',     9),
(11, 'Kiran',  'Rao',       'kiran.rao@univ.com',       10),
(12, 'Laura',  'Scott',     'laura.scott@univ.com',     11),
(13, 'Manoj',  'Iyer',      'manoj.iyer@univ.com',      12),
(14, 'Nina',   'Fernandez', 'nina.fernandez@univ.com',  13),
(15, 'Omar',   'Khan',      'omar.khan@univ.com',       14);

-- 19 Enrollments (taaki "5 se zyada" aur "10 se zyada" wali queries chal sakein)
INSERT INTO Enrollments VALUES
(1,  1,  101, '2022-08-01'),
(2,  2,  102, '2021-08-01'),
(3,  3,  103, '2023-08-01'),
(4,  1,  102, '2023-01-15'),
(5,  4,  101, '2020-08-01'),
(6,  2,  101, '2022-09-01'),
(7,  3,  101, '2023-08-05'),
(8,  5,  101, '2024-08-05'),
(9,  6,  101, '2023-08-10'),
(10, 7,  101, '2022-08-10'),
(11, 3,  102, '2023-08-15'),
(12, 4,  102, '2020-09-01'),
(13, 5,  102, '2024-08-15'),
(14, 6,  102, '2023-08-20'),
(15, 7,  102, '2022-08-20'),
(16, 8,  102, '2024-08-25'),
(17, 9,  102, '2021-08-25'),
(18, 10, 102, '2023-08-30'),
(19, 11, 102, '2022-08-30');



ALTER TABLE Instructors ADD COLUMN Salary DECIMAL(10,2);

UPDATE Instructors
SET Salary = CASE InstructorID
    WHEN 1  THEN 75000
    WHEN 2  THEN 68000
    WHEN 3  THEN 82000
    WHEN 4  THEN 71000
    WHEN 5  THEN 66000
    WHEN 6  THEN 60000
    WHEN 7  THEN 64000
    WHEN 8  THEN 69000
    WHEN 9  THEN 58000
    WHEN 10 THEN 62000
    WHEN 11 THEN 73000
    WHEN 12 THEN 77000
    WHEN 13 THEN 70000
    WHEN 14 THEN 65000
    WHEN 15 THEN 61000
END;



-- Q2.

SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;


-- Q3.

SELECT c.CourseID, c.CourseName, d.DepartmentID, d.DepartmentName, c.Credits
FROM Courses AS c
INNER JOIN Departments AS d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


-- Q4. 

SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;


-- Q5.


SELECT s.StudentID, s.FirstName
FROM Enrollments AS e
INNER JOIN Students AS s ON e.StudentID = s.StudentID
INNER JOIN Courses  AS c ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName
HAVING COUNT(DISTINCT c.CourseName) = 2;


-- Q6.

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


-- Q7. 

SELECT AVG(Credits) AS AvgCredits
FROM Courses;


-- Q8.

SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors AS i
INNER JOIN Departments AS d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


-- Q9. 

SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS number_of_students
FROM Departments AS d
INNER JOIN Courses     AS c ON d.DepartmentID = c.DepartmentID
INNER JOIN Enrollments AS e ON e.CourseID     = c.CourseID
GROUP BY d.DepartmentName;


-- Q10. 

SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID  = c.CourseID;


-- Q11.

SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID  = c.CourseID;


-- Q12.

SELECT DISTINCT s.*
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);


-- Q13.

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


-- Q14. 

SELECT FirstName, LastName, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;


-- Q15.

SELECT EnrollmentID, StudentID, CourseID,
       COUNT(*) OVER (ORDER BY EnrollmentID) AS RunningTotal
FROM Enrollments;


-- Q16.

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS category
FROM Students;


-- =====================================================================
-- SECTION 5 : Q1 - CRUD OPERATIONS ON ALL TABLES


-- ---- Departments ----
UPDATE Departments SET DepartmentName = 'Business Commerce' WHERE DepartmentID = 9;
DELETE FROM Departments WHERE DepartmentID = 15;

-- ---- Students ----
UPDATE Students SET Email = 'divya.nair@gmail.com' WHERE StudentID = 14;
DELETE FROM Students WHERE StudentID = 15;

-- ---- Instructors ----
UPDATE Instructors SET Salary = 67000 WHERE InstructorID = 14;
DELETE FROM Instructors WHERE InstructorID = 15;

-- ---- Courses ----
UPDATE Courses SET Credits = 4 WHERE CourseID = 111;
DELETE FROM Courses WHERE CourseID = 115;

-- ---- Enrollments (tumhare original statements) ----
UPDATE Enrollments SET CourseID = 101 WHERE EnrollmentID = 16;
DELETE FROM Enrollments WHERE EnrollmentID = 17;


SELECT * FROM Enrollments;
SELECT * FROM Courses;
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Instructors;
