-- Netflix weeks end on Sunday (ISODOW = 7)
SELECT DISTINCT week_date
FROM {{ ref('stg_netflix_top10') }}
WHERE EXTRACT(ISODOW FROM week_date) <> 7
