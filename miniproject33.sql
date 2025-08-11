CREATE TABLE assets (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(100)
);

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE assignments (
    asset_id INT,
    user_id INT,
    assigned_date DATE,
    returned_date DATE DEFAULT NULL,
    PRIMARY KEY (asset_id, assigned_date),
    FOREIGN KEY (asset_id) REFERENCES assets(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: Currently assigned assets
SELECT a.name, u.name AS assigned_to
FROM assignments ass
JOIN assets a ON ass.asset_id = a.id
JOIN users u ON ass.user_id = u.id
WHERE ass.returned_date IS NULL;

-- Query: Asset usage history
SELECT * FROM assignments
WHERE asset_id = 1
ORDER BY assigned_date DESC;
