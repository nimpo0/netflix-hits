-- dim_titles must have one row per category and title
SELECT category, show_title, COUNT(*) AS title_rows
FROM {{ ref('dim_titles') }}
GROUP BY category, show_title
HAVING COUNT(*) > 1
