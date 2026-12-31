SELECT
    t.title_type,
    t.primary_title,
    t.start_year,
    r.average_rating,
    r.num_votes
FROM raw_imdb_titles AS t
LEFT JOIN raw_imdb_ratings AS r ON r.tconst = t.tconst
WHERE t.primary_title IN ('Emily in Paris', 'Pride and Prejudice')
ORDER BY r.num_votes::int DESC NULLS LAST;