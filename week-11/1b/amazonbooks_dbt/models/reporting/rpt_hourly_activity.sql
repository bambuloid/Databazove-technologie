SELECT t.hour, COUNT(*) AS rating_count
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_time') }} t ON t.time_id = f.time_id
GROUP BY t.hour
