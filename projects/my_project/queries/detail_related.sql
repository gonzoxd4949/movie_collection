-- Show every time this movie was watched, newest viewing first.
SELECT watched_on AS "Watched on", personal_rating AS "Rating out of 10",
       COALESCE(notes, 'No notes') AS "Notes"
FROM watch_history
WHERE movie_id = :id
ORDER BY watched_on DESC;
