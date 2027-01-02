-- Every country, week and category must have 10 different places in 10 rows
SELECT
    country_name,
    week_date,
    category,
    COUNT(*) AS chart_rows,
    COUNT(DISTINCT weekly_rank) AS places
FROM {{ ref('stg_netflix_top10') }}
GROUP BY country_name, week_date, category
HAVING COUNT(*) <> 10 OR COUNT(DISTINCT weekly_rank) <> 10
