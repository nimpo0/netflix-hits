-- Every country must have data for every week
WITH expected AS (
    SELECT countries.country_name, weeks.week_date
    FROM (SELECT DISTINCT country_name FROM {{ ref('stg_netflix_top10') }}) AS countries
    CROSS JOIN (SELECT DISTINCT week_date FROM {{ ref('stg_netflix_top10') }}) AS weeks
),

actual AS (
    SELECT DISTINCT country_name, week_date
    FROM {{ ref('stg_netflix_top10') }}
)

SELECT expected.country_name, expected.week_date
FROM expected
LEFT JOIN actual USING (country_name, week_date)
WHERE actual.country_name IS NULL
