-- Table: reviews
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    review TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    UNIQUE (user_id, product_id)  -- Prevent duplicate reviews
);

-- Query: Average rating per product
SELECT product_id, AVG(rating) AS avg_rating, COUNT(*) AS review_count
FROM reviews
GROUP BY product_id;

-- Query: Top-rated products (rating >= 4)
SELECT p.id, p.name, AVG(r.rating) AS avg_rating
FROM reviews r
JOIN products p ON r.product_id = p.id
GROUP BY r.product_id
HAVING avg_rating >= 4
ORDER BY avg_rating DESC;
