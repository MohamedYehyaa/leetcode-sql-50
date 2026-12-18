-- Problem: The Number of Employees Which Report to Each Employee (LeetCode 1731)
-- Link: https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- Dialect: T-SQL (MS SQL Server)
-- Summary (AR): عايز المديرين اللى بيديروا موظف او ازيد ومتوسط اعمار الموظفين المرؤسيين 
-- Approach: Self-Join the Employees table to match subordinates (x) with their managers (y),
-- then aggregate report counts and rounded average age per manager.


SELECT
    x.reports_to AS employee_id,
    y.name,
    COUNT(*) AS reports_count,
    ROUND(SUM(x.age) * 1.0 / COUNT(*), 0) AS average_age
FROM Employees AS x
INNER JOIN Employees AS y
    ON y.employee_id = x.reports_to
GROUP BY
    x.reports_to,
    y.name
HAVING COUNT(*) >= 1
ORDER BY employee_id;

