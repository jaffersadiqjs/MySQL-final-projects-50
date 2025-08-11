CREATE TABLE vehicles (
    id INT PRIMARY KEY,
    type VARCHAR(50),
    plate_number VARCHAR(20)
);

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE rentals (
    vehicle_id INT,
    customer_id INT,
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (vehicle_id, start_date),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Query: Rental duration and charge (assume $50/day)
SELECT r.vehicle_id, v.plate_number,
       DATEDIFF(r.end_date, r.start_date) AS days,
       DATEDIFF(r.end_date, r.start_date) * 50 AS charge
FROM rentals r
JOIN vehicles v ON r.vehicle_id = v.id;

-- Query: Vehicles available on a date
SELECT * FROM vehicles v
WHERE NOT EXISTS (
  SELECT 1 FROM rentals r
  WHERE v.id = r.vehicle_id
    AND '2025-08-08' BETWEEN r.start_date AND r.end_date
);
