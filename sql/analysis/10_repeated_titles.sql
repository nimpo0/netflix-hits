-- Which titles take two places in the same chart?
SELECT
    category,
    full_title,
    COUNT(*) AS charts,
    MIN(week_date) AS first_week,
    MAX(week_date) AS last_week
FROM (
    SELECT country_name, week_date, category, full_title
    FROM analytics.stg_netflix_top10
    GROUP BY country_name, week_date, category, full_title
    HAVING COUNT(*) > 1
) AS repeated
GROUP BY category, full_title
ORDER BY charts DESC;
