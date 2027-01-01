SELECT
    netflix.category,
    netflix.show_title,
    imdb.imdb_id,
    imdb.title_type,
    imdb.start_year,
    COALESCE(ratings.num_votes, 0) AS num_votes,
    imdb.start_year >= netflix.first_year - 1
        AND COALESCE(ratings.num_votes, 0) >= 500 AS is_recent_hit
FROM {{ ref('int_netflix_titles') }} AS netflix
JOIN {{ ref('int_imdb_names') }} AS imdb_names ON imdb_names.title_key = netflix.title_key
JOIN {{ ref('stg_imdb_titles') }} AS imdb ON imdb.imdb_id = imdb_names.imdb_id
LEFT JOIN {{ ref('stg_imdb_ratings') }} AS ratings ON ratings.imdb_id = imdb.imdb_id
WHERE netflix.title_key <> ''
  AND imdb.start_year <= netflix.first_year
  AND (
      (netflix.category = 'Films' AND imdb.title_type IN ('movie', 'tvMovie', 'tvSpecial'))
      OR (netflix.category = 'TV' AND imdb.title_type IN ('tvSeries', 'tvMiniSeries'))
  )