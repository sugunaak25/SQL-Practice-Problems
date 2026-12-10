-- 1. Tables Creation
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 2. Data Insertion
INSERT INTO instructors (instructor_id, instructor_name) VALUES
(1, 'Dr. Aris'),
(2, 'Prof. Sarah'),
(3, 'Dr. Helen');

INSERT INTO courses (course_id, course_name, instructor_id) VALUES
(101, 'Data Structures', 1),
(102, 'Linear Algebra', 2),
(103, 'Database Systems', 1),
(104, 'Quantum Physics', NULL); -- No instructor assigned

-- 3. Solution Query
SELECT c.course_name, i.instructor_name
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id;
