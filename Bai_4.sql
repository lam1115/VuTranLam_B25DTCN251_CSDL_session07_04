create database course_management;
use course_management;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(255)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT
);

INSERT INTO Courses (course_id, course_name) VALUES
(1, 'SQL Cơ Bản'),
(2, 'SQL Nâng Cao'),
(3, 'Python Cơ Bản'),
(4, 'Machine Learning'),
(5, 'Data Analyst');

INSERT INTO Enrollments (enrollment_id, student_id, course_id) VALUES
(1, 101, 1),
(2, 102, 2),
(3, 103, 2),
(4, 104, 3),

(5, 105, NULL),
(6, 106, NULL);

-- WHERE chỉ lấy TRUE trong khi NOT IN sẽ trả về TRUE, FALSE, UNKNOWN.

SELECT * FROM Courses c
WHERE NOT EXISTS (
	SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.course_id
);