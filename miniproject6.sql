-- Table: employees
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dept VARCHAR(100)
);

-- Table: projects
CREATE TABLE projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: timesheets
CREATE TABLE timesheets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    project_id INT,
    hours DECIMAL(5,2),
    date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- Query: Total hours per employee per project
SELECT e.name, p.name AS project, SUM(t.hours) AS total_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
JOIN projects p ON t.project_id = p.id
GROUP BY t.emp_id, t.project_id;

-- Query: Weekly log (last 7 days)
SELECT e.name, p.name AS project, t.date, t.hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
JOIN projects p ON t.project_id = p.id
WHERE t.date >= CURDATE() - INTERVAL 7 DAY;
