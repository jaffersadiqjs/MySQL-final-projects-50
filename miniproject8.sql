-- Table: users
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: leads
CREATE TABLE leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    source VARCHAR(100)
);

-- Table: deals
CREATE TABLE deals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lead_id INT,
    user_id INT,
    stage ENUM('new', 'contacted', 'proposal', 'won', 'lost') DEFAULT 'new',
    amount DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lead_id) REFERENCES leads(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: Count deals by stage
SELECT stage, COUNT(*) AS count
FROM deals
GROUP BY stage;

-- Query: Deals assigned to a user in current month
SELECT d.*, l.name AS lead_name, u.name AS user_name
FROM deals d
JOIN leads l ON d.lead_id = l.id
JOIN users u ON d.user_id = u.id
WHERE MONTH(d.created_at) = MONTH(CURDATE())
  AND YEAR(d.created_at) = YEAR(CURDATE());
