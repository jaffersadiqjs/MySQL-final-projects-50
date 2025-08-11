CREATE TABLE courses (
    id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE feedback (
    id INT PRIMARY KEY,
    course_id INT,
    user_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

-- Query: Average rating per course
SELECT c.title, AVG(f.rating) AS avg_rating
FROM feedback f
JOIN courses c ON f.course_id = c.id
GROUP BY f.course_id;

-- Query: Feedback with keywords
SELECT * FROM feedback
WHERE comments LIKE '%difficult%' OR comments LIKE '%great%';
