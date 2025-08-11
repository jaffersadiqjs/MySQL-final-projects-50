CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT,
    product_id INT
);

CREATE TABLE returns (
    id INT PRIMARY KEY,
    order_id INT,
    reason TEXT,
    status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

-- Query: Orders with return info
SELECT o.id AS order_id, r.reason, r.status
FROM orders o
LEFT JOIN returns r ON o.id = r.order_id;

-- Query: Return status count
SELECT status, COUNT(*) AS total
FROM returns
GROUP BY status;
