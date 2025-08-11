CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE workouts (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    type VARCHAR(100)
);

CREATE TABLE workout_logs (
    user_id INT,
    workout_id INT,
    duration INT, -- in minutes
    log_date DATE,
    PRIMARY KEY (user_id, workout_id, log_date),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (workout_id) REFERENCES workouts(id)
);

-- Query: Weekly total duration per user
SELECT user_id, WEEK(log_date) AS week_no, SUM(duration) AS total_minutes
FROM workout_logs
GROUP BY user_id, WEEK(log_date);

-- Query: Logs with workout type
SELECT u.name, w.name AS workout, w.type, wl.duration, wl.log_date
FROM workout_logs wl
JOIN workouts w ON wl.workout_id = w.id
JOIN users u ON wl.user_id = u.id;
