SELECT e.education_name, f.rating, COUNT(*) AS rating_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY e.education_name), 2) AS rating_percentage
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
JOIN {{ ref('sdim_education') }} e ON e.education_id = u.education_id
GROUP BY e.education_name, f.rating
