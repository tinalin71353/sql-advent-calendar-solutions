-- SQL Advent Calendar - Day 20
-- Title: Hot Cocoa Break Logs
-- Difficulty: Medium
--

-- Question:
-- Jack Frost wants to review all the cocoa breaks he actually took — including the cocoa type and the location he drank it in. How would you combine the necessary tables to show each logged break with its matching cocoa details and location?
--

-- Table Schema:
-- Table: cocoa_logs
--   log_id: INT
--   break_id: INT
--   cocoa_id: INT
--
-- Table: break_schedule
--   break_id: INT
--   location_id: INT
--
-- Table: cocoa_types
--   cocoa_id: INT
--   cocoa_name: VARCHAR
--
-- Table: locations
--   location_id: INT
--   location_name: VARCHAR
--

-- My Solution:

SELECT 
  cl.log_id AS log_id,
  bs.break_id AS break_id, 
  l.location_name AS location, 
  ct.cocoa_name AS cocoa_type
FROM locations as l
INNER JOIN break_schedule as bs
  ON l.location_id = bs.location_id
INNER JOIN cocoa_logs as cl
  ON bs.break_id = cl.break_id
INNER JOIN cocoa_types as ct
  ON cl.cocoa_id = ct.cocoa_id
ORDER BY cl.log_id;
