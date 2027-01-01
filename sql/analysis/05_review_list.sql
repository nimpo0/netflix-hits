-- Which uncertain titles matter most? Check these by hand first.
SELECT
    match_status,
    category,
    show_title,
    first_year,
    chart_rows,
    imdb_id,
    imdb_title,
    start_year,
    num_votes
FROM analytics.dim_titles
WHERE match_status IN ('review', 'unmatched')
ORDER BY chart_rows DESC
LIMIT 30;