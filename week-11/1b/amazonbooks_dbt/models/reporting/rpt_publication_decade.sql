SELECT (b.release_year / 10) * 10 AS publication_decade,
    COUNT(*) AS rating_count, ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
WHERE b.release_year IS NOT NULL
GROUP BY (b.release_year / 10) * 10
