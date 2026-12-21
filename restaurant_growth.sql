-- LeetCode 1321: Restaurant Growth (SQL Server / T-SQL)
-- Problem goal: Calculate the rolling 7-day total sum and average (current day + previous 6 days),
-- then use ROW_NUMBER (RN) to skip days 1-6 and start output from day 7 (covering days 1-7).

/* Write your T-SQL query statement below */
with CTE as(
    select visited_on,sum(amount) as amount
    from Customer
    group by visited_on
)


select  visited_on,sum_amount as amount,round(average_amount,2) as average_amount
from(
    select *,
    row_number() over (order by  visited_on) as RN,
    sum(amount) over (order by visited_on  rows between 6 preceding and CURRENT row) as sum_amount,
    avg(amount*1.0) over (order by visited_on  rows between 6 preceding and CURRENT row) as average_amount
    from  CTE
)as new_table
where RN >=7
