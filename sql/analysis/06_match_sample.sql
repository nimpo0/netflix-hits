-- A repeatable random sample of automatic matches to check by hand.
SELECT
    category,
    show_title,
    first_year,
    imdb_title,
    title_type,
    start_year,
    match_status,
    'https://www.imdb.com/title/' || imdb_id AS imdb_link
FROM analytics.dim_titles
WHERE match_status IN ('single', 'clear')
ORDER BY MD5(category || show_title)
LIMIT 30;