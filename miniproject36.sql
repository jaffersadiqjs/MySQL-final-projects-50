CREATE TABLE support_staff (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE tickets (
    id INT PRIMARY KEY,
    user_id INT,
    issue VARCHAR(255),
    status VARCHAR(50),
    created_at DATETIME,
    resolved_at DATETIME
);

CREATE TABLE assignments (
    ticket_id INT,
    staff_id INT,
    PRIMARY KEY (ticket_id, staff_id),
    FOREIGN KEY (ticket_id) REFERENCES tickets(id),
    FOREIGN KEY (staff_id) REFERENCES support_staff(id)
);

-- Query: Average resolution time
SELECT AVG(TIMESTAMPDIFF(HOUR, created_at, resolved_at)) AS avg_resolution_hours
FROM tickets
WHERE resolved_at IS NOT NULL;

-- Query: Ticket count by status
SELECT status, COUNT(*) AS total_tickets
FROM tickets
GROUP BY status;
