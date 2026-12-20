-- Problem: Department Top Three Salaries
-- Link: https://leetcode.com/problems/department-top-three-salaries/
-- Requirement: Return the top three unique highest-paid employees in each department (including ties), showing Department, Employee, and Salary.
-- Approach: Use DENSE_RANK() partitioned by departmentId and ordered by salary DESC inside a subquery/CTE so ties keep the same rank without skipping ranks, then inner join with Department and filter DR <= 3.

SELECT
    depart.name AS Department,
    Emp.name AS Employee,
    Emp.salary
FROM (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS DR
    FROM Employee
) AS Emp
INNER JOIN Department AS depart
    ON Emp.departmentId = depart.id
WHERE Emp.DR <= 3;
