-- SQL Advent Calendar - Day 23
-- Title: Gingerbread House Top Builders
-- Difficulty: Medium
--

-- Question:
-- The Gingerbread House Competition wants to feature the builders who used at least 4 distinct candy types in their designs. How would you identify these builders?
--

-- Table Schema:
-- Table: gingerbread_designs
--   builder_id: INT
--   builder_name: VARCHAR
--   candy_type: VARCHAR
--

-- My Solution:

WITH candy_count AS (
  SELECT 
    builder_name,
    COUNT(DISTINCT candy_type) as distinct_candies
  FROM gingerbread_designs
  GROUP BY builder_id
)

SELECT builder_name
FROM candy_count
WHERE distinct_candies >= 4;