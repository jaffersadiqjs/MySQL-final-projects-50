-- Tables
CREATE TABLE exams (
    id INT PRIMARY KEY,
    course_id INT,
    date DATE
);

CREATE TABLE questions (
    id INT PRIMARY KEY,
    exam_id INT,
    text TEXT,
    correct_option CHAR(1),
    FOREIGN KEY (exam_id) REFERENCES exams(id)
);

CREATE TABLE student_answers (
    student_id INT,
    question_id INT,
    selected_option CHAR(1),
    PRIMARY KEY (student_id, question_id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);

-- Sample Query: Student score
SELECT sa.student_id, COUNT(*) AS score
FROM student_answers sa
JOIN questions q ON sa.question_id = q.id
WHERE sa.selected_option = q.correct_option
GROUP BY sa.student_id;
