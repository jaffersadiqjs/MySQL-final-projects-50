-- Tables
CREATE TABLE courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(100)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE enrollments (
    course_id INT,
    student_id INT,
    enroll_date DATE,
    PRIMARY KEY (course_id, student_id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

-- Sample Query: Students per course
SELECT c.title, COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id;
