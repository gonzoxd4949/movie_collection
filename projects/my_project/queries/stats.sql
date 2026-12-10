-- Show the main totals and the average movie runtime on the home page.
SELECT
    (SELECT COUNT(*) FROM movies) AS "Movies",
    (SELECT COUNT(*) FROM directors) AS "Directors",
    (SELECT COUNT(*) FROM genres) AS "Genres",
    (SELECT ROUND(AVG(runtime)) FROM movies) AS "Average runtime";
