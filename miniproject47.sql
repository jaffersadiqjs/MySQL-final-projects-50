CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE complaints (
    id INT PRIMARY KEY,
    title VARCHAR(200),
    department_id INT,
    status VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE responses (
    id INT PRIMARY KEY,
    complaint_id INT,
    responder_id INT,
    message TEXT,
    FOREIGN KEY (complaint_id) REFERENCES complaints(id)
);

-- Query: Complaints by status
SELECT status, COUNT(*) AS count
FROM complaints
GROUP BY status;

-- Query: Complaint load per department
SELECT d.name, COUNT(c.id) AS complaint_count
FROM departments d
LEFT JOIN complaints c ON d.id = c.department_id
GROUP BY d.id;
