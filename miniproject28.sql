CREATE TABLE courses (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE lessons (
    id INT PRIMARY KEY,
    course_id INT,
    title VARCHAR(100),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

CREATE TABLE progress (
    student_id INT,
    lesson_id INT,
    completed_at DATE,
    PRIMARY KEY (student_id, lesson_id),
    FOREIGN KEY (lesson_id) REFERENCES lessons(id)
);

-- Query: Completion percentage per student/course
SELECT p.student_id, l.course_id,
       COUNT(DISTINCT p.lesson_id) / COUNT(DISTINCT l.id) * 100 AS completion_percent
FROM lessons l
LEFT JOIN progress p ON l.id = p.lesson_id
GROUP BY p.student_id, l.course_id;
