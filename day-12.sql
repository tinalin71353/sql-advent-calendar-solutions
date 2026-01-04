-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: Hard
--

-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_messages AS (
  SELECT 
    sender_id,
    DATE(sent_at) as message_date,
    COUNT(message_id) AS n_messages,
    RANK() OVER (
      PARTITION BY DATE(sent_at) 
      ORDER BY COUNT(message_id) DESC
    ) AS rank
  FROM npn_messages
  GROUP BY sender_id, DATE(sent_at)
)

SELECT u.user_name AS name, 
  m.message_date, 
  m.n_messages
FROM npn_users AS u
INNER JOIN daily_messages AS m
  ON u.user_id = m.sender_id
WHERE rank = 1
ORDER BY message_date, name;