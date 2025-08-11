-- Table: suppliers
CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: inventory_logs
CREATE TABLE inventory_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    supplier_id INT,
    action ENUM('add', 'remove') NOT NULL,
    qty INT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

-- Trigger: Auto-update stock on inventory log insert
DELIMITER //
CREATE TRIGGER update_stock_after_log
AFTER INSERT ON inventory_logs
FOR EACH ROW
BEGIN
    IF NEW.action = 'add' THEN
        UPDATE products SET stock = stock + NEW.qty WHERE id = NEW.product_id;
    ELSEIF NEW.action = 'remove' THEN
        UPDATE products SET stock = stock - NEW.qty WHERE id = NEW.product_id;
    END IF;
END;
//
DELIMITER ;

-- Query: Check current stock status
SELECT id, name, stock,
CASE
    WHEN stock < 10 THEN 'Low Stock'
    WHEN stock BETWEEN 10 AND 50 THEN 'Moderate Stock'
    ELSE 'In Stock'
END AS stock_status
FROM products;
