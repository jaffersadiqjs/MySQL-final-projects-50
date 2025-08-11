CREATE TABLE events (
    id INT PRIMARY KEY,
    title VARCHAR(200),
    max_capacity INT
);

CREATE TABLE attendees (
    event_id INT,
    user_id INT,
    registered_at DATETIME,
    PRIMARY KEY (event_id, user_id),
    FOREIGN KEY (event_id) REFERENCES events(id)
);

-- Query: Participant count per event
SELECT e.title, COUNT(a.user_id) AS total_attendees
FROM events e
LEFT JOIN attendees a ON e.id = a.event_id
GROUP BY e.id;

-- Query: Events at or over capacity
SELECT e.title, COUNT(a.user_id) AS attendees, e.max_capacity
FROM events e
JOIN attendees a ON e.id = a.event_id
GROUP BY e.id
HAVING attendees >= e.max_capacity;
