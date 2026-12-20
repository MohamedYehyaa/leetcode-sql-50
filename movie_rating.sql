-- Problem: Movie Rating
-- Link: https://leetcode.com/problems/movie-rating/
-- Requirement: Find the name of the user who has rated the greatest number of movies (ties broken lexicographically),
  --and the movie with the highest average rating in February 2020 (ties broken lexicographically).
-- Approach: Isolate each TOP (1) query inside its own CTE so ORDER BY applies independently before UNION ALL,
    -- then combine both results under the results column.

WITH user_CTE AS (
    SELECT TOP (1)
        u.name
    FROM MovieRating AS movie
    INNER JOIN Users AS u
        ON movie.user_id = u.user_id
    GROUP BY u.name
    ORDER BY COUNT(u.name) DESC, u.name ASC
),
movie_CTE AS (
    SELECT TOP (1)
        title
    FROM MovieRating AS rating
    INNER JOIN Movies AS movie
        ON movie.movie_id = rating.movie_id
    WHERE created_at >= '2020-02-01'
      AND created_at <= '2020-02-29'
    GROUP BY title
    ORDER BY AVG(rating.rating * 1.0) DESC, title ASC
)
SELECT name AS results
FROM user_CTE
UNION ALL
SELECT title
FROM movie_CTE;
