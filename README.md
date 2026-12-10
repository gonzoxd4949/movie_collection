# Movie Collection

**Live site:** Add your Render URL after deployment.  
**Built by:** Student, CIS 4720

Movie Collection is a small movie catalog for keeping track of movie titles, directors, genres, release years, runtimes, and personal watch history. A visitor can browse and search the collection, view details and watch records, see a genre report, and add a movie.

**Database design**

![Movie Collection ER diagram](erd.png)

| Table | What one row is |
|---|---|
| directors | One movie director and their country |
| genres | One movie genre |
| movies | One movie, linked to one director and one genre |
| watch_history | One viewing of a movie, including date and optional rating/notes |

The `movies` table has foreign keys to `directors` and `genres`. The `watch_history` table has a foreign key to `movies`, allowing one movie to have many viewing records. The project includes a `movie_catalog` view and a `check_movie_year` trigger.

---

## About this starter

This is a small Flask web app where **you write the database and the SQL**. The Python and the web pages are already done. Every page runs one SQL file that you write:

| Page | What it shows | Your SQL file |
|---|---|---|
| Home | Numbers across the top | `queries/stats.sql` |
| Browse | Every item, as a table | `queries/list.sql` |
| Detail | One item, plus related rows | `queries/detail.sql`, `queries/detail_related.sql` |
| Search | Items matching the search words | `queries/search.sql` |
| Report | A summary with GROUP BY | `queries/report.sql` |
| Add | A form that inserts a new row | `queries/add.sql` (plus `settings.py`) |

Underneath them all are `schema.sql` (your tables) and `seed.sql` (your sample rows). The app builds a fresh SQLite database from those two files every time it starts.

It comes with a finished example, **Valley Library**, in `projects/library_example`. Your project is in `projects/my_project`.

## The guide

Work through the instructor's guides in order: `docs/01-before-you-start.md` through `docs/08-troubleshooting.md`.

## Commands you will use

Run these in the VS Code terminal, inside this folder.

| Command | What it does |
|---|---|
| `python app.py` | Starts the website at http://127.0.0.1:5000 (stop it with Ctrl + C) |
| `python check.py` | Checks your project against every requirement |
| `python try_sql.py scratch.sql` | Runs the SQL in a file and prints the result as a table |

## Requirements checklist

- [x] A topic of your own, with `settings.py` filled in (replace Student/course details)
- [x] At least 3 tables, each with a primary key
- [x] At least 2 foreign keys linking the tables
- [x] At least 10 rows in every table
- [x] All query files written
- [x] Search uses the `:term` placeholder
- [x] An ER diagram saved as `erd.png`
- [x] Generative AI review saved as `erd-ai-review.pdf`
- [x] CIS 4720: at least one view and one trigger
- [x] SQL statements have short comments above them
- [ ] GitHub repository created and project pushed
- [ ] Deployed on Render and added to the Capstone page
