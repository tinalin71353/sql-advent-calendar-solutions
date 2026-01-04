-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: Hard
--

-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

WITH completed_goals AS (
  SELECT
    user_type,
    COUNT(*) as goals_completed
  FROM user_goals
  WHERE goal_status = 'Completed'
  GROUP BY user_id, user_type
)
  
SELECT
  user_type,
  AVG(goals_completed) AS avg_goals_completed
FROM completed_goals
GROUP BY user_type;