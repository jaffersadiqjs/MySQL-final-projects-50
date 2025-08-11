CREATE TABLE restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE delivery_agents (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    restaurant_id INT,
    user_id INT,
    placed_at DATETIME,
    delivered_at DATETIME,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id)
);

CREATE TABLE deliveries (
    order_id INT PRIMARY KEY,
    agent_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(id)
);

-- Query: Delivery time per order
SELECT o.id, TIMESTAMPDIFF(MINUTE, o.placed_at, o.delivered_at) AS delivery_minutes
FROM orders o;

-- Query: Orders handled per agent
SELECT da.name, COUNT(*) AS orders_delivered
FROM deliveries d
JOIN delivery_agents da ON d.agent_id = da.id
GROUP BY d.agent_id;
