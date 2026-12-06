WITH normalized AS (
    SELECT
        CASE
            WHEN UPPER(TRIM(isbn)) ~ '^[0-9]{1,9}$' THEN LPAD(UPPER(TRIM(isbn)), 10, '0')
            ELSE UPPER(TRIM(isbn))
        END AS isbn,
        NULLIF(TRIM(title), '') AS title,
        NULLIF(TRIM(author), '') AS author,
        CASE
            WHEN TRIM(release_year) ~ '^[0-9]{4}$'
             AND TRIM(release_year)::INT BETWEEN 1450 AND EXTRACT(year FROM CURRENT_DATE)::INT
            THEN TRIM(release_year)::INT
        END AS release_year,
        NULLIF(TRIM(publisher), '') AS publisher
    FROM {{ source('bronze', 'books') }}
    WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
),

ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY isbn ORDER BY title, author, release_year, publisher) AS rn
    FROM normalized
)

SELECT isbn, title, author, release_year, publisher
FROM ranked
WHERE rn = 1
