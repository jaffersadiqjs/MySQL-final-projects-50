CREATE TABLE donors (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE causes (
    id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE donations (
    id INT PRIMARY KEY,
    donor_id INT,
    cause_id INT,
    amount DECIMAL(10,2),
    donated_at DATE,
    FOREIGN KEY (donor_id) REFERENCES donors(id),
    FOREIGN KEY (cause_id) REFERENCES causes(id)
);

-- Query: Total donations per cause
SELECT c.title, SUM(d.amount) AS total_amount
FROM donations d
JOIN causes c ON d.cause_id = c.id
GROUP BY c.id;

-- Query: Top 3 causes
SELECT c.title, SUM(d.amount) AS total_amount
FROM donations d
JOIN causes c ON d.cause_id = c.id
GROUP BY c.id
ORDER BY total_amount DESC
LIMIT 3;
