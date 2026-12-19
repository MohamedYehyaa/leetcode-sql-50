-- Problem: 1164. Product Price at a Given Date
-- Link: https://leetcode.com/problems/product-price-at-a-given-date/
-- Requirement: Find the price of every product on 2019-08-16, assuming a default price of 10 before any price change.
-- Approach: Extract all distinct product IDs in a CTE, LEFT OUTER JOIN to a subquery ranking price changes on or before 2019-08-16 using ROW_NUMBER(), filter for RN = 1 or unmatched products, and default missing prices with ISNULL(..., 10).

WITH id_table AS (
    SELECT DISTINCT product_id AS id
    FROM Products
)
SELECT
    id_table.id AS product_id,
    ISNULL(new_table.new_price, 10) AS price
FROM id_table
LEFT OUTER JOIN (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY product_id
            ORDER BY change_date DESC
        ) AS RN
    FROM Products
    WHERE change_date <= '2019-08-16'
) AS new_table
    ON id_table.id = new_table.product_id
WHERE new_table.RN = 1
   OR new_table.new_price IS NULL;
