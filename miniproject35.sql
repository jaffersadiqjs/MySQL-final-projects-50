CREATE TABLE surveys (
    id INT PRIMARY KEY,
    title VARCHAR(200)
);

CREATE TABLE questions (
    id INT PRIMARY KEY,
    survey_id INT,
    question_text VARCHAR(255),
    FOREIGN KEY (survey_id) REFERENCES surveys(id)
);

CREATE TABLE responses (
    user_id INT,
    question_id INT,
    answer_text VARCHAR(255),
    PRIMARY KEY (user_id, question_id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);

-- Query: Count responses per answer for a question
SELECT question_id, answer_text, COUNT(*) AS total_responses
FROM responses
GROUP BY question_id, answer_text;

-- Pivot-style: Count yes/no
SELECT question_id,
       SUM(answer_text = 'Yes') AS yes_count,
       SUM(answer_text = 'No') AS no_count
FROM responses
GROUP BY question_id;
