-- Tables
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE salaries (
    emp_id INT,
    month VARCHAR(10),
    base DECIMAL(10,2),
    bonus DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);

CREATE TABLE deductions (
    emp_id INT,
    month VARCHAR(10),
    reason VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);

-- Sample Query: Net salary
SELECT s.emp_id, s.month,
       s.base + s.bonus AS gross_salary,
       COALESCE(SUM(d.amount), 0) AS total_deductions,
       (s.base + s.bonus - COALESCE(SUM(d.amount), 0)) AS net_salary
FROM salaries s
LEFT JOIN deductions d ON s.emp_id = d.emp_id AND s.month = d.month
GROUP BY s.emp_id, s.month;
