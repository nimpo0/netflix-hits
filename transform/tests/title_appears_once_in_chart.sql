-- Two different films can share a name, so this is a warning and not an error
{{ config(severity='warn') }}

SELECT country_name, week_date, category, full_title, COUNT(*) AS places
FROM {{ ref('stg_netflix_top10') }}
GROUP BY country_name, week_date, category, full_title
HAVING COUNT(*) > 1
