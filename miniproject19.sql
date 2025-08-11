-- Tables
CREATE TABLE loans (
    id INT PRIMARY KEY,
    user_id INT,
    principal DECIMAL(10,2),
    interest_rate DECIMAL(5,2)
);

CREATE TABLE payments (
    loan_id INT,
    amount DECIMAL(10,2),
    paid_on DATE,
    FOREIGN KEY (loan_id) REFERENCES loans(id)
);

-- Sample Query: Paid vs due
SELECT l.id, l.user_id,
       l.principal + (l.principal * l.interest_rate / 100) AS total_due,
       COALESCE(SUM(p.amount), 0) AS total_paid,
       (l.principal + (l.principal * l.interest_rate / 100)) - COALESCE(SUM(p.amount), 0) AS remaining
FROM loans l
LEFT JOIN payments p ON l.id = p.loan_id
GROUP BY l.id;
