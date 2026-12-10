-- Find movies when the title, director, or genre matches the search words.
SELECT movie_id AS id, title AS "Movie", director_name AS "Director",
       genre_name AS "Genre", release_year AS "Year"
FROM movie_catalog
WHERE title LIKE '%' || :term || '%'
   OR director_name LIKE '%' || :term || '%'
   OR genre_name LIKE '%' || :term || '%'
ORDER BY title;
