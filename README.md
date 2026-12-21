# LeetCode SQL 50 — Selected T-SQL Solutions

After completing the **LeetCode SQL 50** study plan using **SQL Server (T-SQL)**, I curated **12 problems** from the list that required deeper query logic, edge-case handling, or multi-step aggregations rather than basic filtering.

## Why These 12 Problems?
Instead of uploading 50 routine queries, this repository focuses on problems involving:
- **Window Functions:** Rolling frames (`ROWS` vs. `RANGE`), ranking (`DENSE_RANK`), and row numbering.
- **Joins & Aggregations:** `CROSS JOIN` combinations, weighted averages, and multi-step `GROUP BY`.
- **String & Collation Rules:** Case-sensitive pattern matching using `COLLATE` (`Latin1_General_CS_AS`).
- **Multi-Step Logic:** CTEs, self-joins, conditional aggregation, and date-based filtering.

## Highlighted Solutions

| # | Problem | Key Concepts | Solution |
| :--- | :--- | :--- | :--- |
| 1174 | Immediate Food Delivery II | First-Order Filtering, Conditional Aggregation | [1174. Immediate Food Delivery II](./1174.%20Immediate%20Food%20Delivery%20II) |
| 1280 | Students and Examinations | `CROSS JOIN`, `LEFT JOIN`, `COUNT()` | [1280_students_and_examinations.sql](./1280_students_and_examinations.sql) |
| 1251 | Average Selling Price | Weighted Average, Date-Range Join, `COALESCE` | [average_selling_price.sql](./average_selling_price.sql) |
| 1907 | Count Salary Categories | Conditional Bucketing, `UNION` / `LEFT JOIN` | [count_salary_categories.sql](./count_salary_categories.sql) |
| 196 | Delete Duplicate Emails | Self-Join / `ROW_NUMBER` Deduplication | [delete_duplicate_emails.sql](./delete_duplicate_emails.sql) |
| 185 | Department Top Three Salaries | `DENSE_RANK()`, `PARTITION BY` | [department_top_three_salaries.sql](./department_top_three_salaries.sql) |
| 1517 | Find Users With Valid E-Mails | `COLLATE`, Pattern Matching | [find-users-with-valid-emails.sql](./find-users-with-valid-emails.sql) |
| 585 | Investments in 2016 | Window `COUNT()`, Subqueries / CTEs | [investments_in_2016.sql](./investments_in_2016.sql) |
| 1341 | Movie Rating | `UNION ALL`, Multi-Criteria `ORDER BY` | [movie_rating.sql](./movie_rating.sql) |
| 1164 | Product Price at a Given Date | Point-in-Time Lookup, `COALESCE` | [product_price_at_a_given_date.sql](./product_price_at_a_given_date.sql) |
| 1321 | Restaurant Growth | Rolling 7-Day Window (`ROWS`), `CTE` | [restaurant_growth.sql](./restaurant_growth.sql) |
| 1731 | The Number of Employees Which Report to Each Employee | Self-Join, `GROUP BY`, `ROUND` | [the-number-of-employees-which-report-to-each-employee.sql](./the-number-of-employees-which-report-to-each-employee.sql) |

*(Additional foundational queries are also organized under `Basic Aggregate Functions/` and `Basic Joins/`.)*

## Notes
- **SQL Dialect:** Written and tested for **Microsoft SQL Server (T-SQL)**.
- **Focus:** Clean CTE structure and explicit edge-case handling over compact one-liners.
