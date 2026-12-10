-- List every movie with its director and genre, newest releases first.
SELECT movie_id AS id, title AS "Movie", director_name AS "Director",
       genre_name AS "Genre", release_year AS "Year", runtime AS "Minutes"
FROM movie_catalog
ORDER BY release_year DESC, title;
