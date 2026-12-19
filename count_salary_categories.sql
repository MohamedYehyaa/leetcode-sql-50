-- Problem: Count Salary Categories
-- Link: https://leetcode.com/problems/count-salary-categories/
-- Requirement: Classify each bank account by income into Low Salary (< 20000), Average Salary (20000-50000),
    -- or High Salary (> 50000), and return the account count for every category, including zero-count categories.
-- Approach: Build a CTE of all three categories via VALUES, LEFT OUTER JOIN it to a subquery classifying Accounts with CASE,
  -- and aggregate with COUNT(A.status) so zero-count categories remain visible.

WITH new_CTE AS (
    SELECT category
    FROM (VALUES ('Low Salary'), ('Average Salary'), ('High Salary')) AS t(category)
)
SELECT
    C.category,
    COUNT(A.status) AS accounts_count
FROM new_CTE AS C
LEFT OUTER JOIN (
    SELECT
        *,
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income >= 20000 AND income <= 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END AS status
    FROM Accounts
) AS A
    ON C.category = A.status
GROUP BY C.category;
