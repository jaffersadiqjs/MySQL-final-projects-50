CREATE TABLE genres (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE movies (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    release_year INT,
    genre_id INT,
    FOREIGN KEY (genre_id) REFERENCES genres(id)
);

CREATE TABLE ratings (
    user_id INT,
    movie_id INT,
    score INT CHECK (score BETWEEN 1 AND 10),
    PRIMARY KEY (user_id, movie_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id)
);

-- Query: Average rating per movie
SELECT m.title, AVG(r.score) AS avg_rating
FROM ratings r
JOIN movies m ON r.movie_id = m.id
GROUP BY r.movie_id;

-- Query: Movies by genre with ratings
SELECT g.name AS genre, m.title, AVG(r.score) AS avg_rating
FROM movies m
JOIN genres g ON m.genre_id = g.id
LEFT JOIN ratings r ON m.id = r.movie_id
GROUP BY m.id;
