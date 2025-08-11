CREATE TABLE jobs (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    frequency VARCHAR(50) -- e.g., 'Daily', 'Weekly'
);

CREATE TABLE job_logs (
    id INT PRIMARY KEY,
    job_id INT,
    run_time DATETIME,
    status VARCHAR(50),
    FOREIGN KEY (job_id) REFERENCES jobs(id)
);

-- Query: Last and next run estimate
SELECT j.name,
       MAX(l.run_time) AS last_run,
       DATE_ADD(MAX(l.run_time), INTERVAL 1 DAY) AS next_run
FROM jobs j
JOIN job_logs l ON j.id = l.job_id
WHERE j.frequency = 'Daily'
GROUP BY j.id;

-- Query: Status summary
SELECT job_id, status, COUNT(*) AS count
FROM job_logs
GROUP BY job_id, status;
