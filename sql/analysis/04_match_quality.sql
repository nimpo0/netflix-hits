-- How many Netflix titles were found in IMDb, and how much of the chart do they cover?
SELECT
    match_status,
    COUNT(*) AS titles,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS percent_of_titles,
    ROUND(100.0 * SUM(chart_rows) / SUM(SUM(chart_rows)) OVER (), 1) AS percent_of_chart
FROM analytics.dim_titles
GROUP BY match_status
ORDER BY titles DESC;