-- Tables
CREATE TABLE clients (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE invoices (
    id INT PRIMARY KEY,
    client_id INT,
    date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

CREATE TABLE invoice_items (
    invoice_id INT,
    description VARCHAR(100),
    quantity INT,
    rate DECIMAL(10,2),
    FOREIGN KEY (invoice_id) REFERENCES invoices(id)
);

-- Sample Query: Invoice totals
SELECT i.id, c.name,
       SUM(ii.quantity * ii.rate) AS total
FROM invoices i
JOIN clients c ON i.client_id = c.id
JOIN invoice_items ii ON i.id = ii.invoice_id
GROUP BY i.id;
