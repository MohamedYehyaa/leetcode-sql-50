-- Problem: Investments in 2016
-- Link: https://leetcode.com/problems/investments-in-2016/
-- Requirement: Report the sum of tiv_2016 (rounded to two decimal places) for policyholders who share tiv_2015 with at least one other policyholder and have a unique (lat, lon) location.
-- Approach: Use window COUNT(*) OVER() partitioned by tiv_2015 and by (lat, lon) inside a CTE to flag repeated investments and unique cities without losing row granularity, then filter and aggregate with ROUND(SUM(...), 2).

WITH PolicyCounts AS (
    SELECT
        tiv_2016,
        COUNT(*) OVER (PARTITION BY tiv_2015) AS tiv_2015_count,
        COUNT(*) OVER (PARTITION BY lat, lon) AS location_count
    FROM Insurance
)
SELECT
    CAST(ROUND(SUM(tiv_2016), 2) AS DECIMAL(18, 2)) AS tiv_2016
FROM PolicyCounts
WHERE tiv_2015_count > 1
  AND location_count = 1;
