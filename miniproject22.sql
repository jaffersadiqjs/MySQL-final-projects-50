CREATE TABLE polls (
    id INT PRIMARY KEY,
    question VARCHAR(255)
);

CREATE TABLE options (
    id INT PRIMARY KEY,
    poll_id INT,
    option_text VARCHAR(100),
    FOREIGN KEY (poll_id) REFERENCES polls(id)
);

CREATE TABLE votes (
    user_id INT,
    option_id INT,
    voted_at DATETIME,
    PRIMARY KEY (user_id, option_id),
    FOREIGN KEY (option_id) REFERENCES options(id)
);

-- Query: Count votes per option
SELECT o.option_text, COUNT(v.user_id) AS vote_count
FROM options o
LEFT JOIN votes v ON o.id = v.option_id
WHERE o.poll_id = 1
GROUP BY o.id;

-- Constraint: Prevent duplicate votes per user per poll (enforced via app logic or trigger)
