-- Tables
CREATE TABLE accounts (
    id INT PRIMARY KEY,
    user_id INT,
    balance DECIMAL(10,2)
);

CREATE TABLE transactions (
    id INT PRIMARY KEY,
    account_id INT,
    type ENUM('credit', 'debit'),
    amount DECIMAL(10,2),
    timestamp DATETIME,
    FOREIGN KEY (account_id) REFERENCES accounts(id)
);

-- Sample Query: Running balance using CTE (MySQL 8+)
WITH txn AS (
    SELECT account_id, timestamp, type, amount,
        CASE WHEN type = 'credit' THEN amount ELSE -amount END AS adjusted_amount
    FROM transactions
)
SELECT account_id, timestamp,
       SUM(adjusted_amount) OVER (PARTITION BY account_id ORDER BY timestamp) AS running_balance
FROM txn;
