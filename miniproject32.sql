CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE threads (
    id INT PRIMARY KEY,
    title VARCHAR(200),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE posts (
    id INT PRIMARY KEY,
    thread_id INT,
    user_id INT,
    content TEXT,
    parent_post_id INT DEFAULT NULL,
    posted_at DATETIME,
    FOREIGN KEY (thread_id) REFERENCES threads(id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (parent_post_id) REFERENCES posts(id)
);

-- Query: Replies to a post (self join)
SELECT p1.id AS reply_id, p1.content, p2.id AS parent_id, p2.content AS parent_content
FROM posts p1
JOIN posts p2 ON p1.parent_post_id = p2.id;

-- Query: Post count per thread
SELECT t.title, COUNT(p.id) AS total_posts
FROM threads t
LEFT JOIN posts p ON t.id = p.thread_id
GROUP BY t.id;
