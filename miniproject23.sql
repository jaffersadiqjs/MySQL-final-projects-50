CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE conversations (
    id INT PRIMARY KEY
);

CREATE TABLE messages (
    id INT PRIMARY KEY,
    conversation_id INT,
    sender_id INT,
    message_text TEXT,
    sent_at DATETIME,
    FOREIGN KEY (conversation_id) REFERENCES conversations(id),
    FOREIGN KEY (sender_id) REFERENCES users(id)
);

-- Query: Recent message per conversation
SELECT m.*
FROM messages m
JOIN (
    SELECT conversation_id, MAX(sent_at) AS last_msg
    FROM messages
    GROUP BY conversation_id
) latest ON m.conversation_id = latest.conversation_id AND m.sent_at = latest.last_msg;
