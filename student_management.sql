-- Create Database
CREATE DATABASE student_db;
USE student_db;

-- Create Students Table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50)
);

-- Create Marks Table (with CASCADE to avoid delete error)
CREATE TABLE marks (
    mark_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id) 
    REFERENCES students(student_id) 
    ON DELETE CASCADE
);

-- Insert Data into Students
INSERT INTO students (student_id, name, age, department) VALUES
(1, 'Aishwarya', 21, 'CSE'),
(2, 'Rahul', 22, 'ECE'),
(3, 'Sneha', 21, 'CSE');

-- Insert Data into Marks
INSERT INTO marks (student_id, subject, marks) VALUES
(1, 'Maths', 90),
(1, 'DBMS', 85),
(2, 'Maths', 75),
(2, 'DBMS', 80),
(3, 'Maths', 95),
(3, 'DBMS', 88);

-- View all students
SELECT * FROM students;

-- View all marks
SELECT * FROM marks;

-- JOIN: Combine student and marks
SELECT s.name, s.department, m.subject, m.marks
FROM students s
JOIN marks m ON s.student_id = m.student_id;

-- Total marks of each student
SELECT s.name, SUM(m.marks) AS total_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Find topper
SELECT s.name, SUM(m.marks) AS total_marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY total_marks DESC
LIMIT 1;

-- Update marks
UPDATE marks
SET marks = 92
WHERE student_id = 1 AND subject = 'Maths';

-- Delete student (will auto delete marks due to CASCADE)
DELETE FROM students WHERE student_id = 2;

-- Final check
SELECT * FROM students;
SELECT * FROM marks;