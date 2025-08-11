CREATE TABLE teams (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE matches (
    id INT PRIMARY KEY,
    team1_id INT,
    team2_id INT,
    match_date DATE,
    FOREIGN KEY (team1_id) REFERENCES teams(id),
    FOREIGN KEY (team2_id) REFERENCES teams(id)
);

CREATE TABLE scores (
    match_id INT,
    team_id INT,
    score INT,
    PRIMARY KEY (match_id, team_id),
    FOREIGN KEY (match_id) REFERENCES matches(id),
    FOREIGN KEY (team_id) REFERENCES teams(id)
);

-- Query: Win count per team
SELECT team_id, COUNT(*) AS wins
FROM (
    SELECT s1.team_id
    FROM scores s1
    JOIN scores s2 ON s1.match_id = s2.match_id AND s1.team_id != s2.team_id
    WHERE s1.score > s2.score
) AS wins_table
GROUP BY team_id;

-- Query: Leaderboard
SELECT t.name, COUNT(w.team_id) AS wins
FROM (
    SELECT s1.team_id
    FROM scores s1
    JOIN scores s2 ON s1.match_id = s2.match_id AND s1.team_id != s2.team_id
    WHERE s1.score > s2.score
) w
JOIN teams t ON w.team_id = t.id
GROUP BY t.id
ORDER BY wins DESC;
