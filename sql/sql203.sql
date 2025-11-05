-- filepath: /student-attendance-db/student-attendance-db/sql/sql203.sql
-- DDL: Create students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

-- DDL: Create attendance table
CREATE TABLE attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    total_classes INT,
    attended_classes INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- DDL: Create performance table
CREATE TABLE performance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course VARCHAR(100),
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Q1: Display all students' names, IDs, and departments
SELECT name, student_id, department FROM students;

-- Q2: Calculate the attendance percentage for each student
SELECT 
    s.student_id, 
    s.name, 
    (a.attended_classes * 100.0 / a.total_classes) AS attendance_percentage
FROM 
    students s
JOIN 
    attendance a ON s.student_id = a.student_id;

-- Q3: Show students whose attendance percentage is below 75%
SELECT 
    s.student_id, 
    s.name, 
    (a.attended_classes * 100.0 / a.total_classes) AS attendance_percentage
FROM 
    students s
JOIN 
    attendance a ON s.student_id = a.student_id
WHERE 
    (a.attended_classes * 100.0 / a.total_classes) < 75;

-- Q5: Names and courses of students who scored less than 50 in any course
SELECT 
    s.name, 
    p.course
FROM 
    students s
JOIN 
    performance p ON s.student_id = p.student_id
WHERE 
    p.score < 50;

-- Q6: Students with 100% attendance
SELECT 
    s.student_id, 
    s.name
FROM 
    students s
JOIN 
    attendance a ON s.student_id = a.student_id
WHERE 
    a.attended_classes = a.total_classes;

-- Q7: Top 3 students with the highest average scores
SELECT 
    s.student_id, 
    s.name, 
    AVG(p.score) AS average_score
FROM 
    students s
JOIN 
    performance p ON s.student_id = p.student_id
GROUP BY 
    s.student_id, s.name
ORDER BY 
    average_score DESC
LIMIT 3;

-- Q8: Names of students in "CSE" department with average score above 80%
SELECT 
    s.name
FROM 
    students s
JOIN 
    performance p ON s.student_id = p.student_id
WHERE 
    s.department = 'CSE'
GROUP BY 
    s.student_id, s.name
HAVING 
    AVG(p.score) > 80;

-- Q9: Courses where no student scored more than 90%
SELECT 
    course
FROM 
    performance
GROUP BY 
    course
HAVING 
    MAX(score) <= 90;

-- Q10: Students at risk (attendance < 75% AND avg score < 50%)
SELECT 
    s.student_id,
    s.name
FROM 
    students s
JOIN 
    attendance a ON s.student_id = a.student_id
JOIN 
    performance p ON s.student_id = p.student_id
GROUP BY
    s.student_id, s.name, a.attended_classes, a.total_classes
HAVING
    (a.attended_classes * 100.0 / a.total_classes) < 75
    AND AVG(p.score) < 50;