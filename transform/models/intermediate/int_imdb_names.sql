SELECT imdb_id, {{ title_key('primary_title') }} AS title_key
FROM {{ ref('stg_imdb_titles') }}
WHERE NOT is_adult

UNION

SELECT imdb_id, {{ title_key('original_title') }} AS title_key
FROM {{ ref('stg_imdb_titles') }}
WHERE NOT is_adult