-- How many titles enter the Ukrainian Top 10 for the first time each week?
WITH flagged AS (
    SELECT
        week_date,
        category,
        week_date = MIN(week_date) OVER (PARTITION BY category, full_title) AS is_new
    FROM analytics.stg_netflix_top10
    WHERE country_name = 'Ukraine'
),

weekly AS (
    SELECT
        week_date,
        category,
        COUNT(*) FILTER (WHERE is_new) AS new_titles
    FROM flagged
    GROUP BY week_date, category
)

SELECT
    week_date,
    category,
    new_titles,
    ROUND(
        AVG(new_titles) OVER (
            PARTITION BY category
            ORDER BY week_date
            ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
        ),
        1
    ) AS average_last_4_weeks
FROM weekly
WHERE week_date > (SELECT MIN(week_date) FROM weekly)
ORDER BY week_date DESC, category;