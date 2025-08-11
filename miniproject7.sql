-- Table: employees
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: leave_types
CREATE TABLE leave_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL
);

-- Table: leave_requests
CREATE TABLE leave_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    leave_type_id INT,
    from_date DATE,
    to_date DATE,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id),
    CHECK (to_date >= from_date)
);

-- Query: Total leaves taken by each employee
SELECT e.name, lt.type_name, COUNT(*) AS leave_count
FROM leave_requests lr
JOIN employees e ON lr.emp_id = e.id
JOIN leave_types lt ON lr.leave_type_id = lt.id
WHERE lr.status = 'approved'
GROUP BY lr.emp_id, lr.leave_type_id;

-- Optional: Query to check for overlapping leave requests
SELECT * FROM leave_requests lr1
JOIN leave_requests lr2 
  ON lr1.emp_id = lr2.emp_id 
 AND lr1.id <> lr2.id
 AND lr1.from_date <= lr2.to_date
 AND lr1.to_date >= lr2.from_date;
