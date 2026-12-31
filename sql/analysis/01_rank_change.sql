-- How did each title in Ukraine move compared with the previous week?
WITH history AS (
    SELECT
        week_date,
        category,
        full_title,
        weekly_rank,
        LAG(weekly_rank) OVER title_weeks AS previous_rank,
        LAG(week_date) OVER title_weeks AS previous_week
    FROM analytics.stg_netflix_top10
    WHERE country_name = 'Ukraine'
    WINDOW title_weeks AS (PARTITION BY category, full_title ORDER BY week_date)
)

SELECT
    category,
    weekly_rank,
    full_title,
    CASE
        WHEN previous_week = week_date - 7 THEN previous_rank - weekly_rank
    END AS places_gained,
    CASE
        WHEN previous_week IS NULL THEN 'new'
        WHEN previous_week < week_date - 7 THEN 'returned'
        WHEN previous_rank > weekly_rank THEN 'up'
        WHEN previous_rank < weekly_rank THEN 'down'
        ELSE 'same'
    END AS movement
FROM history
WHERE week_date = (SELECT MAX(week_date) FROM history)
ORDER BY category, weekly_rank;