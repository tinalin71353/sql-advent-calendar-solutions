-- SQL Advent Calendar - Day 5
-- Title: Elf Vacation Status
-- Difficulty: Medium
--

-- Question:
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--

-- Table Schema:
-- Table: elves
--   elf_id: INT
--   elf_name: VARCHAR
--
-- Table: vacations
--   elf_id: INT
--   start_date: DATE
--   return_date: DATE
--

-- My Solution:

SELECT 
    e.elf_name,
    COALESCE(
        TO_CHAR(MAX(v.return_date), 'YYYY-MM-DD'),
        'Still resting'
    ) AS return_status
FROM elves AS e
LEFT JOIN vacations AS v
    ON e.elf_id = v.elf_id
GROUP BY
    e.elf_id,
    e.elf_name
ORDER BY
    e.elf_name;