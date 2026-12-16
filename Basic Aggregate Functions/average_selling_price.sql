/*
===============================================================================
Problem: Average Selling Price (per product)
Goal: Calculate the average selling price for each product based on unit sales
      within each valid price period (returning 0 if there are no sales).
Approach:
  1. LEFT OUTER JOIN `Prices` with `UnitsSold` on `product_id` and date range
     (`purchase_date` between `start_date` and `end_date`) so products without
     matching sales are preserved.
  2. Compute `total_sales = units * price` per matched row.
  3. Group by `product_id`, cast `SUM(total_sales)` to `DECIMAL(18, 2)` to
     preserve decimal precision, use `NULLIF(SUM(units), 0)` to avoid
     division by zero, wrap with `COALESCE(..., 0)` for zero-unit cases, and
     round to 2 decimal places using `ROUND(..., 2)`.
Link: https://leetcode.com/problems/average-selling-price/
===============================================================================
*/

SELECT
    product_id,
    ROUND(
        COALESCE(
            CAST(SUM(total_sales) AS DECIMAL(18, 2)) / NULLIF(SUM(units), 0),
            0
        ),
        2
    ) AS average_price
FROM (
    SELECT
        P.product_id AS product_id,
        units * price AS total_sales,
        units
    FROM Prices P
    LEFT OUTER JOIN UnitsSold U
        ON P.product_id = U.product_id
        AND (purchase_date BETWEEN P.start_date AND P.end_date)
) AS new_table
GROUP BY
    product_id;
