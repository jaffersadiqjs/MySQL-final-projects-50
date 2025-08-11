CREATE TABLE rooms (
    id INT PRIMARY KEY,
    number VARCHAR(10),
    type VARCHAR(50)
);

CREATE TABLE guests (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    room_id INT,
    guest_id INT,
    from_date DATE,
    to_date DATE,
    FOREIGN KEY (room_id) REFERENCES rooms(id),
    FOREIGN KEY (guest_id) REFERENCES guests(id)
);

-- Query: Check available rooms between two dates
SELECT * FROM rooms r
WHERE r.id NOT IN (
    SELECT b.room_id
    FROM bookings b
    WHERE '2025-08-08' BETWEEN b.from_date AND b.to_date
       OR '2025-08-10' BETWEEN b.from_date AND b.to_date
       OR b.from_date BETWEEN '2025-08-08' AND '2025-08-10'
);
