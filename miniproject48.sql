CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE batches (
    id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    expiry_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Query: Expired stock
SELECT p.name, b.quantity, b.expiry_date
FROM batches b
JOIN products p ON b.product_id = p.id
WHERE b.expiry_date < CURDATE();

-- Query: Total remaining per product
SELECT p.name, SUM(b.quantity) AS total_remaining
FROM products p
JOIN batches b ON p.id = b.product_id
WHERE b.expiry_date >= CURDATE()
GROUP BY p.id;
