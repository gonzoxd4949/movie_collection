/* Movie Collection database tables. Parent tables are created first. */

-- Keep one record for each movie director.
CREATE TABLE directors (
    director_id INTEGER PRIMARY KEY,
    director_name TEXT NOT NULL,
    country TEXT
);

-- Keep each movie and link it to its director and genre.
CREATE TABLE genres (
    genre_id INTEGER PRIMARY KEY,
    genre_name TEXT NOT NULL UNIQUE
);

-- Store each movie once and use foreign keys for its director and genre.
CREATE TABLE movies (
    movie_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    director_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    release_year INTEGER NOT NULL,
    runtime INTEGER,
    FOREIGN KEY (director_id) REFERENCES directors(director_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- Store each viewing as a separate event linked to one movie.
CREATE TABLE watch_history (
    watch_id INTEGER PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    watched_on TEXT NOT NULL,
    personal_rating INTEGER CHECK (personal_rating BETWEEN 1 AND 10),
    notes TEXT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- Provide movie and director names together for browse and search pages.
CREATE VIEW movie_catalog AS
SELECT m.movie_id, m.title, d.director_name, g.genre_name,
       m.release_year, m.runtime
FROM movies m
JOIN directors d ON d.director_id = m.director_id
JOIN genres g ON g.genre_id = m.genre_id;

-- Reject a movie release year that is later than the current year.
CREATE TRIGGER check_movie_year
BEFORE INSERT ON movies
FOR EACH ROW
WHEN NEW.release_year > CAST(strftime('%Y', 'now') AS INTEGER)
BEGIN
    SELECT RAISE(ABORT, 'Release year cannot be in the future');
END;
