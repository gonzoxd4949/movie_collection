-- Show one movie, its director details, and its watch statistics.
SELECT m.movie_id AS id, m.title AS "Title",
       d.director_name AS "Director", d.country AS "Director's country",
       g.genre_name AS "Genre", m.release_year AS "Release year",
       m.runtime AS "Runtime in minutes",
       (SELECT COUNT(*) FROM watch_history w WHERE w.movie_id = m.movie_id) AS "Times watched",
       (SELECT ROUND(AVG(personal_rating), 1) FROM watch_history w WHERE w.movie_id = m.movie_id) AS "Average rating"
FROM movies m
JOIN directors d ON d.director_id = m.director_id
JOIN genres g ON g.genre_id = m.genre_id
WHERE m.movie_id = :id;
