-- Every place in the chart must be from 1 to 10
SELECT *
FROM {{ ref('stg_netflix_top10') }}
WHERE weekly_rank IS NULL OR weekly_rank NOT BETWEEN 1 AND 10
