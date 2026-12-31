WITH cleaned AS (
    SELECT
        country_name,
        country_iso2 AS country_code,
        week::date AS week_date,
        category,
        weekly_rank::int AS weekly_rank,
        TRIM(show_title) AS show_title,
        NULLIF(TRIM(season_title), 'N/A') AS season_title,
        cumulative_weeks_in_top_10::int AS weeks_in_top_10
    FROM {{ source('raw', 'raw_netflix') }}
)

SELECT
    *,
    COALESCE(season_title, show_title) AS full_title
FROM cleaned