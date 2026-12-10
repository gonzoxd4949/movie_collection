
SITE_NAME = "Movie Collection"
TAGLINE = "A collection of movies, directors, genres, and personal watch history."
ICON = "film"

YOUR_NAME = "Diego Gonzalez"
COURSE = "CIS 4720"
GITHUB_URL = "https://github.com/gonzoxd4949/movie-collection" 
ITEM = "movie"
ITEMS = "movies"

BROWSE_TITLE = "All movies"
BROWSE_INTRO = "Browse the collection by title, director, genre, and release year."

DETAIL_RELATED_TITLE = "Watch history"
DETAIL_RELATED_EMPTY = "This movie has no watch history yet."

SEARCH_HINT = "Search by movie title, director, or genre"

REPORT_TITLE = "Movies by genre"
REPORT_INTRO = "The number of movies in each genre and their average runtime."

ADD_TITLE = "Add a movie"

# These boxes collect the info needed to add a movie.
ADD_FORM = [
    {"name": "title", "label": "Movie title", "type": "text", "required": True},
    {"name": "director_id", "label": "Director", "type": "select",
     "options": "queries/add_directors.sql", "required": True},
    {"name": "genre_id", "label": "Genre", "type": "select",
     "options": "queries/add_genres.sql", "required": True},
    {"name": "release_year", "label": "Release year", "type": "number", "required": True},
    {"name": "runtime", "label": "Runtime in minutes", "type": "number"},
]
