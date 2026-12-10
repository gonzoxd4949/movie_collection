-- Save the new movie using the values entered on the Add form.
INSERT INTO movies (title, director_id, genre_id, release_year, runtime)
VALUES (:title, :director_id, :genre_id, :release_year, :runtime);
