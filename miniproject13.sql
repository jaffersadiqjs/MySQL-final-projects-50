-- Tables
CREATE TABLE books (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100)
);

CREATE TABLE members (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE borrows (
    id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

-- Sample Query: Fine (assume ₹10 per day after 14 days)
SELECT b.id, m.name, DATEDIFF(return_date, borrow_date) - 14 AS overdue_days,
       (CASE WHEN DATEDIFF(return_date, borrow_date) > 14 
             THEN (DATEDIFF(return_date, borrow_date) - 14) * 10 ELSE 0 END) AS fine
FROM borrows b
JOIN members m ON b.member_id = m.id;
