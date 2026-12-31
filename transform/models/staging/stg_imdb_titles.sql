SELECT
    tconst AS imdb_id,
    title_type,
    primary_title,
    original_title,
    is_adult = '1' AS is_adult,
    SUBSTRING(start_year FROM '^[0-9]+$')::int AS start_year,
    SUBSTRING(end_year FROM '^[0-9]+$')::int AS end_year,
    SUBSTRING(runtime_minutes FROM '^[0-9]+$')::int AS runtime_minutes,
    NULLIF(genres, '\N') AS genres
FROM {{ source('raw', 'raw_imdb_titles') }}