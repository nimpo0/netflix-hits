SELECT
    tconst AS imdb_id,
    average_rating::numeric(3, 1) AS average_rating,
    num_votes::int AS num_votes
FROM {{ source('raw', 'raw_imdb_ratings') }}