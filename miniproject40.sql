CREATE TABLE freelancers (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    skill VARCHAR(100)
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    client_name VARCHAR(100),
    title VARCHAR(200)
);

CREATE TABLE proposals (
    freelancer_id INT,
    project_id INT,
    bid_amount DECIMAL(10,2),
    status ENUM('Pending', 'Accepted', 'Rejected'),
    PRIMARY KEY (freelancer_id, project_id),
    FOREIGN KEY (freelancer_id) REFERENCES freelancers(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- Query: Accepted proposals
SELECT f.name, p.title, pr.bid_amount
FROM proposals pr
JOIN freelancers f ON pr.freelancer_id = f.id
JOIN projects p ON pr.project_id = p.id
WHERE pr.status = 'Accepted';

-- Query: Project count per freelancer
SELECT f.name, COUNT(pr.project_id) AS project_count
FROM proposals pr
JOIN freelancers f ON pr.freelancer_id = f.id
GROUP BY f.id;
