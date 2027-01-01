WITH ranked AS (
    SELECT
        *,
        COUNT(*) OVER (PARTITION BY category, show_title) AS candidates,
        ROW_NUMBER() OVER best_first AS place,
        LEAD(num_votes) OVER best_first AS next_votes,
        LEAD(is_recent_hit) OVER best_first AS next_is_recent_hit
    FROM {{ ref('int_title_candidates') }}
    WINDOW best_first AS (
        PARTITION BY category, show_title
        ORDER BY is_recent_hit DESC, num_votes DESC, imdb_id
    )
),

automatic AS (
    SELECT
        category,
        show_title,
        imdb_id,
        CASE
            WHEN candidates = 1 THEN 'single'
            WHEN is_recent_hit AND NOT next_is_recent_hit THEN 'clear'
            WHEN is_recent_hit = next_is_recent_hit AND num_votes > 10 * next_votes THEN 'clear'
            ELSE 'review'
        END AS match_status
    FROM ranked
    WHERE place = 1
),

matched AS (
    SELECT
        netflix.category,
        netflix.show_title,
        netflix.first_year,
        netflix.chart_rows,
        CASE
            WHEN manual.show_title IS NOT NULL THEN manual.imdb_id
            ELSE automatic.imdb_id
        END AS imdb_id,
        CASE
            WHEN manual.imdb_id IS NOT NULL THEN 'manual'
            WHEN manual.show_title IS NOT NULL THEN 'not_in_imdb'
            ELSE COALESCE(automatic.match_status, 'unmatched')
        END AS match_status
    FROM {{ ref('int_netflix_titles') }} AS netflix
    LEFT JOIN automatic USING (category, show_title)
    LEFT JOIN {{ ref('manual_matches') }} AS manual USING (category, show_title)
)

SELECT
    matched.*,
    imdb.primary_title AS imdb_title,
    imdb.title_type,
    imdb.start_year,
    imdb.runtime_minutes,
    imdb.genres,
    ratings.average_rating,
    ratings.num_votes
FROM matched
LEFT JOIN {{ ref('stg_imdb_titles') }} AS imdb USING (imdb_id)
LEFT JOIN {{ ref('stg_imdb_ratings') }} AS ratings USING (imdb_id)