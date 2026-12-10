-- Count movies and calculate their average runtime in each genre.
SELECT g.genre_name AS "Genre",
       ROUND(AVG(m.runtime)) AS "Average minutes",
       COUNT(m.movie_id) AS "Movies"
FROM genres g
LEFT JOIN movies m ON m.genre_id = g.genre_id
GROUP BY g.genre_id, g.genre_name
ORDER BY COUNT(m.movie_id) DESC, g.genre_name;
