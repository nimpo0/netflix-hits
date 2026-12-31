CREATE TABLE IF NOT EXISTS raw_imdb_titles (
    tconst          TEXT,
    title_type      TEXT,
    primary_title   TEXT,
    original_title  TEXT,
    is_adult        TEXT,
    start_year      TEXT,
    end_year        TEXT,
    runtime_minutes TEXT,
    genres          TEXT
);

CREATE TABLE IF NOT EXISTS raw_imdb_ratings (
    tconst         TEXT,
    average_rating TEXT,
    num_votes      TEXT
);