CREATE TABLE tenants (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    tenant_id INT,
    FOREIGN KEY (tenant_id) REFERENCES tenants(id)
);

CREATE TABLE data (
    id INT PRIMARY KEY,
    tenant_id INT,
    content TEXT,
    FOREIGN KEY (tenant_id) REFERENCES tenants(id)
);

-- Query: Get all data for a tenant
SELECT d.*
FROM data d
WHERE d.tenant_id = 1;

-- Query: Users per tenant
SELECT t.name, COUNT(u.id) AS user_count
FROM tenants t
JOIN users u ON t.id = u.tenant_id
GROUP BY t.id;
