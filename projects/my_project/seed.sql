/* Sample records for the Movie Collection. All names and data are fictional. */

-- Add directors first so movie rows can refer to them.
INSERT INTO directors (director_id, director_name, country) VALUES
    (1, 'Avery Stone', 'United States'),
    (2, 'Mina Park', 'South Korea'),
    (3, 'Lucas Bennett', 'United Kingdom'),
    (4, 'Sofia Rivera', 'Mexico'),
    (5, 'Noah Chen', 'Canada'),
    (6, 'Isabella Rossi', 'Italy'),
    (7, 'Ethan Brooks', 'United States'),
    (8, 'Amara Okafor', 'Nigeria'),
    (9, 'Hugo Martin', 'France'),
    (10, 'Priya Shah', 'India');

-- Add the genres used by the movie collection.
INSERT INTO genres (genre_id, genre_name) VALUES
    (1, 'Action'),
    (2, 'Comedy'),
    (3, 'Drama'),
    (4, 'Science Fiction'),
    (5, 'Horror'),
    (6, 'Adventure'),
    (7, 'Romance'),
    (8, 'Animation'),
    (9, 'Mystery'),
    (10, 'Documentary');

-- Add movies and connect each one to a director and genre.
INSERT INTO movies (movie_id, title, director_id, genre_id, release_year, runtime) VALUES
    (1, 'Midnight Signal', 1, 4, 2022, 116),
    (2, 'The Last Summer Map', 2, 3, 2021, 108),
    (3, 'Laughing Matters', 3, 2, 2020, 94),
    (4, 'River of Glass', 4, 9, 2023, 121),
    (5, 'Northbound', 5, 6, 2019, 132),
    (6, 'A Quiet October', 6, 5, 2022, 101),
    (7, 'Second Chance Cafe', 7, 7, 2018, 105),
    (8, 'Sky Garden', 8, 8, 2024, 97),
    (9, 'The Blue Archive', 9, 10, 2020, 88),
    (10, 'City of Embers', 10, 1, 2023, 129),
    (11, 'Paper Planets', 2, 4, 2024, 112),
    (12, 'One More Weekend', 7, 2, 2021, 99);

-- Add sample viewing records linked to existing movies.
INSERT INTO watch_history (watch_id, movie_id, watched_on, personal_rating, notes) VALUES
    (1, 1, '2026-01-12', 9, 'Great science fiction story'),
    (2, 2, '2026-01-20', 8, 'Strong performances'),
    (3, 3, '2026-02-02', 7, 'Funny weekend movie'),
    (4, 4, '2026-02-14', 8, 'Interesting mystery'),
    (5, 5, '2026-03-01', 9, 'Excellent adventure'),
    (6, 6, '2026-03-15', 6, 'Creepy atmosphere'),
    (7, 7, '2026-04-03', 8, 'Enjoyable romance'),
    (8, 8, '2026-04-19', 10, 'Beautiful animation'),
    (9, 9, '2026-05-06', 7, 'Learned something new'),
    (10, 10, '2026-05-22', 9, 'Exciting action'),
    (11, 1, '2026-06-10', 10, 'Watched it again'),
    (12, 11, '2026-06-28', 8, 'Creative visuals');
