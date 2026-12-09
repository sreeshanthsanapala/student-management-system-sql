
-- ==========================================
-- STUDENT MANAGEMENT SYSTEM
-- Database: MySQL
-- ==========================================

-- STEP 1: Create Database

DROP DATABASE IF EXISTS student_management;
CREATE DATABASE student_management;

USE student_management;


-- STEP 2: Create Students Table

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);


-- STEP 3: Insert Student Records

INSERT INTO Students (name, age, gender, email, phone, city)
VALUES
('Rahul', 21, 'Male', 'rahul@gmail.com', '9876543210', 'Hyderabad'),
('Priya', 20, 'Female', 'priya@gmail.com', '9876543211', 'Chennai'),
('Arjun', 22, 'Male', 'arjun@gmail.com', '9876543212', 'Bangalore'),
('Sneha', 21, 'Female', 'sneha@gmail.com', '9876543213', 'Mumbai'),
('Kiran', 23, 'Male', 'kiran@gmail.com', '9876543214', 'Delhi');


-- STEP 4: Create Courses Table

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    duration VARCHAR(50),
    fees DECIMAL(10,2)
);


-- STEP 5: Insert Course Records

INSERT INTO Courses (course_name, duration, fees)
VALUES
('Java Programming', '3 Months', 5000),
('Python Programming', '3 Months', 4500),
('Web Development', '4 Months', 6000),
('Data Science', '6 Months', 10000),
('Database Management', '2 Months', 3500);


-- STEP 6: Create Student_Courses Table

CREATE TABLE Student_Courses (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


-- STEP 7: Insert Enrollment Records

INSERT INTO Student_Courses
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-01-10'),
(2, 2, '2026-01-12'),
(3, 3, '2026-01-15'),
(4, 4, '2026-01-18'),
(5, 5, '2026-01-20'),
(1, 3, '2026-02-01'),
(2, 1, '2026-02-05');


-- STEP 8: Create Marks Table

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(100),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


-- STEP 9: Insert Marks

INSERT INTO Marks (student_id, subject, marks)
VALUES
(1, 'SQL', 85),
(1, 'Java', 90),
(2, 'SQL', 92),
(2, 'Python', 88),
(3, 'SQL', 76),
(3, 'Java', 80),
(4, 'SQL', 95),
(4, 'Python', 91),
(5, 'SQL', 72),
(5, 'Java', 78);


-- ==========================================
-- STEP 10: SQL QUERIES
-- ==========================================

-- 1. Display all students

SELECT * FROM Students;


-- 2. Display all courses

SELECT * FROM Courses;


-- 3. Search students from Hyderabad

SELECT * FROM Students
WHERE city = 'Hyderabad';


-- 4. Sort students by age

SELECT * FROM Students
ORDER BY age ASC;


-- 5. Count total students

SELECT COUNT(*) AS total_students
FROM Students;


-- 6. Group students by gender

SELECT gender, COUNT(*) AS total
FROM Students
GROUP BY gender;


-- 7. Calculate average marks

SELECT AVG(marks) AS average_marks
FROM Marks;


-- 8. Find highest marks

SELECT MAX(marks) AS highest_marks
FROM Marks;


-- 9. Find lowest marks

SELECT MIN(marks) AS lowest_marks
FROM Marks;


-- 10. Find students scoring above 80

SELECT * FROM Marks
WHERE marks > 80;


-- 11. Display student names with marks

SELECT Students.name, Marks.subject, Marks.marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id;


-- 12. Display students with enrolled courses

SELECT Students.name, Courses.course_name
FROM Students
INNER JOIN Student_Courses
ON Students.student_id = Student_Courses.student_id
INNER JOIN Courses
ON Student_Courses.course_id = Courses.course_id;


-- 13. Calculate average marks of each student

SELECT Students.name, AVG(Marks.marks) AS average_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.name;


-- 14. Find marks above the overall average

SELECT Students.name, Marks.subject, Marks.marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
WHERE Marks.marks > (
    SELECT AVG(marks) FROM Marks
);


-- 15. Update student city

UPDATE Students
SET city = 'Hyderabad'
WHERE student_id = 2;


-- 16. Verify updated record

SELECT * FROM Students
WHERE student_id = 2;


-- 17. Delete a student (optional example)
-- Uncomment only if you want to delete student 5.

-- DELETE FROM Students
-- WHERE student_id = 5;


-- ==========================================
-- PROJECT COMPLETED
-- ==========================================
