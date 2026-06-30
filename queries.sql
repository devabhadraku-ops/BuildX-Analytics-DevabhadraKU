PART B2


-- Query 1: WHERE Clause
-- This query retrieves all match records from the 2023 IPL season.
SELECT
    match_id,
    season,
    batting_team,
    bowling_team,
    venue,
    city
FROM cleaned_dataset
WHERE season = 2023;


-- Query 2: GROUP BY + SUM
-- This query calculates the total runs scored by each batting team across all IPL seasons.
SELECT
    batting_team,
    SUM(total_runs) AS total_runs_scored
FROM cleaned_dataset
GROUP BY batting_team;


-- Query 3: ORDER BY DESC
-- This query ranks batting teams from the highest to the lowest based on total runs scored.
SELECT
    batting_team,
    SUM(total_runs) AS total_runs_scored
FROM cleaned_dataset
GROUP BY batting_team
ORDER BY total_runs_scored DESC;


-- Query 4: HAVING Clause
-- This query displays only the batting teams that have scored more than 20,000 total runs.
SELECT
    batting_team,
    SUM(total_runs) AS total_runs_scored
FROM cleaned_dataset
GROUP BY batting_team
HAVING SUM(total_runs) > 20000;


-- Query 5: LIKE Clause
-- This query finds all venues whose names start with the letter 'M'.
SELECT DISTINCT
    venue
FROM cleaned_dataset
WHERE venue LIKE 'M%';


-- Query 6: Advanced Analytical Query
-- This query identifies the top 10 batters by total runs scored.
-- It also calculates the number of balls faced and the average runs scored per ball.
SELECT
    batter,
    batting_team,
    SUM(batter_runs) AS total_runs,
    COUNT(ball_no) AS balls_faced,
    ROUND(AVG(batter_runs), 2) AS average_runs
FROM cleaned_dataset
GROUP BY batter, batting_team
HAVING SUM(batter_runs) > 500
ORDER BY total_runs DESC
LIMIT 10;