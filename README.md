# Netflix Hits

Analysis of Netflix weekly Top 10 charts across 93 countries since 2021.

**Tech stack:** Python, pandas, PostgreSQL, dbt, Docker

Top 10 TV shows in Ukraine, week ending December 27, 2026:

![Top 10 TV shows in Ukraine](images/ukraine_top10.png)

SQL analysis with results: [notebooks/analysis.ipynb](notebooks/analysis.ipynb)

## Data sources

| Source | What it provides | Rows loaded |
| --- | --- | --- |
| [Netflix Top 10](https://www.netflix.com/tudum/top10) | Weekly rankings by country | 534,520 |
| [IMDb datasets](https://developer.imdb.com/non-commercial-datasets/) | Type, year, runtime and genres of movies and TV shows | 1,374,069 |
| [IMDb datasets](https://developer.imdb.com/non-commercial-datasets/) | Ratings and number of votes | 1,749,636 |

Data files are not included in this repository. IMDb data is for personal and non-commercial use only.

Information courtesy of IMDb (https://www.imdb.com). Used with permission.

## Data quality

15 automated dbt tests run with every build.

| Found problem | How it was found | What I did |
| --- | --- | --- |
| One country's charts stop in 2022, so it has 252 missing weeks | `country_has_every_week` | Excluded in `stg_netflix_top10`, 93 countries remain |
| Different films share a name in the same chart, like "Inheritance" and "The Mummy" (27 charts) | `title_appears_once_in_chart` | Kept as a warning and documented as a limitation |
| "Flood" was matched to the wrong film | Manual check of 30 matches | Fixed in `manual_matches.csv` |
| Two different films share the name "Leo" | Manual review | Documented as a limitation |

To check the tests themselves, I added a broken row (place 11): 3 tests failed as expected.

## Getting started

Create a `.env` file:

```
POSTGRES_USER=netflix_user
POSTGRES_PASSWORD=your_password
POSTGRES_DB=netflix
```

Run in PowerShell:

```powershell
py -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
docker compose up -d
docker compose cp sql/01_create_raw_netflix.sql db:/tmp/create.sql
docker compose exec db psql -U netflix_user -d netflix -f /tmp/create.sql
docker compose cp sql/02_create_raw_imdb.sql db:/tmp/create_imdb.sql
docker compose exec db psql -U netflix_user -d netflix -f /tmp/create_imdb.sql
.venv\Scripts\python src/load_netflix.py
.venv\Scripts\python src/load_imdb.py
.venv\Scripts\python src/run_dbt.py build
```
