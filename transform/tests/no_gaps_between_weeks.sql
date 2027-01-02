-- The data must have no missing weeks for all countries at once
SELECT week_date, previous_week
FROM (
    SELECT week_date, LAG(week_date) OVER (ORDER BY week_date) AS previous_week
    FROM (SELECT DISTINCT week_date FROM {{ ref('stg_netflix_top10') }}) AS weeks
) AS ordered
WHERE week_date - previous_week <> 7
