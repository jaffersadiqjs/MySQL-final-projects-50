CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE locations (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE entry_logs (
    id INT PRIMARY KEY,
    user_id INT,
    location_id INT,
    entry_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (location_id) REFERENCES locations(id)
);

-- Query: Entry count per location
SELECT l.name, COUNT(e.id) AS entry_count
FROM entry_logs e
JOIN locations l ON e.location_id = l.id
GROUP BY l.id;

-- Query: Entries on a specific day
SELECT * FROM entry_logs
WHERE DATE(entry_time) = '2025-08-08';
