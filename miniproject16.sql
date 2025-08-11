-- Tables
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE expenses (
    id INT PRIMARY KEY,
    user_id INT,
    category_id INT,
    amount DECIMAL(10,2),
    date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Sample Query: Monthly spending by category
SELECT c.name, MONTH(e.date) AS month, SUM(e.amount) AS total
FROM expenses e
JOIN categories c ON e.category_id = c.id
GROUP BY c.id, MONTH(e.date);
