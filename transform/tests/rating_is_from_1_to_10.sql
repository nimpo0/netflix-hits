-- IMDb ratings must be from 1 to 10
SELECT *
FROM {{ ref('stg_imdb_ratings') }}
WHERE average_rating IS NULL OR average_rating NOT BETWEEN 1 AND 10
