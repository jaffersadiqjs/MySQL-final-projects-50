CREATE TABLE jobs (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    company VARCHAR(100)
);

CREATE TABLE candidates (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE applications (
    job_id INT,
    candidate_id INT,
    status VARCHAR(50),
    applied_at DATE,
    PRIMARY KEY (job_id, candidate_id),
    FOREIGN KEY (job_id) REFERENCES jobs(id),
    FOREIGN KEY (candidate_id) REFERENCES candidates(id)
);

-- Query: Applicant count per job
SELECT j.title, COUNT(a.candidate_id) AS applicants
FROM jobs j
LEFT JOIN applications a ON j.id = a.job_id
GROUP BY j.id;

-- Query: Filter candidates by status
SELECT c.name, a.status
FROM applications a
JOIN candidates c ON a.candidate_id = c.id
WHERE a.status = 'Shortlisted';
