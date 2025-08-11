CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE subscriptions (
    id INT PRIMARY KEY,
    user_id INT,
    plan_name VARCHAR(100),
    start_date DATE,
    renewal_cycle VARCHAR(20), -- 'Monthly', 'Yearly'
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: Calculate next renewal date
SELECT id, user_id, plan_name, 
       CASE renewal_cycle
           WHEN 'Monthly' THEN DATE_ADD(start_date, INTERVAL 1 MONTH)
           WHEN 'Yearly' THEN DATE_ADD(start_date, INTERVAL 1 YEAR)
       END AS next_renewal
FROM subscriptions;

-- Query: Check expired subscriptions
SELECT * FROM subscriptions
WHERE (
    (renewal_cycle = 'Monthly' AND DATE_ADD(start_date, INTERVAL 1 MONTH) < CURDATE())
    OR
    (renewal_cycle = 'Yearly' AND DATE_ADD(start_date, INTERVAL 1 YEAR) < CURDATE())
);
