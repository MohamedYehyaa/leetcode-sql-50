-- LeetCode: Find Users With Valid E-Mails (SQL Server / T-SQL)


SELECT *
FROM Users
WHERE mail COLLATE Latin1_General_CS_AS LIKE '[a-zA-Z]%@leetcode.com'
  AND mail NOT LIKE '%[()#^$%!=*&+]%'
  AND mail NOT LIKE '%[@]%@leetcode.com';
