SELECT
    ROW_NUMBER() OVER (ORDER BY author)::INT AS author_id,
    author AS author_name
FROM (SELECT DISTINCT author FROM {{ ref('stg_books') }} WHERE author IS NOT NULL) a

UNION ALL

SELECT -1, 'Unknown'