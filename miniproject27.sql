CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE notifications (
    id INT PRIMARY KEY,
    user_id INT,
    message TEXT,
    status ENUM('Unread', 'Read') DEFAULT 'Unread',
    created_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: Count of unread notifications
SELECT user_id, COUNT(*) AS unread_count
FROM notifications
WHERE status = 'Unread'
GROUP BY user_id;

-- Query: Mark as read
UPDATE notifications
SET status = 'Read'
WHERE user_id = 1 AND status = 'Unread';
