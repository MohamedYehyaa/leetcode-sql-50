-- Problem: Delete Duplicate Emails
-- Link: https://leetcode.com/problems/delete-duplicate-emails/
-- Requirement: Delete all duplicate emails in Person, keeping only the unique email with the smallest id.
-- Approach: Assign a row number per email ordered by id using a CTE with ROW_NUMBER() OVER (PARTITION BY email ORDER BY id), then delete rows where RN > 1.

WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY email ORDER BY id) AS RN
    FROM Person
)
DELETE FROM ranked
WHERE RN > 1;
