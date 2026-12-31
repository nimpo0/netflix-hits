-- Which titles stayed in the Ukrainian Top 10 for the most weeks in a row?
WITH weeks AS (
    SELECT DISTINCT category, full_title, week_date
    FROM analytics.stg_netflix_top10
    WHERE country_name = 'Ukraine'
),

numbered AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category, full_title
            ORDER BY week_date
        ) AS week_number
    FROM weeks
),

streaks AS (
    SELECT
        category,
        full_title,
        MIN(week_date) AS first_week,
        MAX(week_date) AS last_week,
        COUNT(*) AS weeks_in_a_row
    FROM numbered
    GROUP BY category, full_title, week_date - (week_number * 7)::int
),

ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY weeks_in_a_row DESC) AS place
    FROM streaks
)

SELECT category, place, full_title, weeks_in_a_row, first_week, last_week
FROM ranked
WHERE place <= 5
ORDER BY category, place, full_title;