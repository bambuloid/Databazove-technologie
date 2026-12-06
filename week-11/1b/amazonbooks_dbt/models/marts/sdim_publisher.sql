SELECT
    ROW_NUMBER() OVER (ORDER BY publisher)::INT AS publisher_id,
    publisher AS publisher_name
FROM (SELECT DISTINCT publisher FROM {{ ref('stg_books') }} WHERE publisher IS NOT NULL) p

UNION ALL

SELECT -1, 'Unknown'