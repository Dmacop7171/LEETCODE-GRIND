WITH top_user AS (
  SELECT u.name
  FROM Users u
  JOIN MovieRating r ON r.user_id = u.user_id
  GROUP BY u.user_id, u.name
  ORDER BY COUNT(*) DESC, u.name
  LIMIT 1
),
top_movie AS (
  SELECT m.title
  FROM Movies m
  JOIN MovieRating mr ON mr.movie_id = m.movie_id
  WHERE mr.created_at >= '2020-02-01'
    AND mr.created_at <  '2020-03-01'
  GROUP BY m.movie_id, m.title
  ORDER BY AVG(mr.rating) DESC, m.title
  LIMIT 1
)
SELECT name AS results FROM top_user
UNION ALL
SELECT title FROM top_movie;