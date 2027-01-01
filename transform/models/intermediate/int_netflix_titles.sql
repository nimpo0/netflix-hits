SELECT
    category,
    show_title,
    {{ title_key('show_title') }} AS title_key,
    EXTRACT(YEAR FROM MIN(week_date))::int AS first_year,
    COUNT(*) AS chart_rows
FROM {{ ref('stg_netflix_top10') }}
GROUP BY category, show_title