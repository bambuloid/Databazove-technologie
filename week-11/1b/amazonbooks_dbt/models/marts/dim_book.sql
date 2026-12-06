SELECT
    b.isbn,
    b.title,
    b.release_year,
    COALESCE(a.author_id, -1) AS author_id,
    COALESCE(p.publisher_id, -1) AS publisher_id
FROM {{ ref('stg_books') }} b
LEFT JOIN {{ ref('sdim_author') }} a ON a.author_name = b.author AND a.author_id > 0
LEFT JOIN {{ ref('sdim_publisher') }} p ON p.publisher_name = b.publisher AND p.publisher_id > 0

UNION ALL

SELECT 'UNKNOWN', 'Unknown', NULL, -1, -1