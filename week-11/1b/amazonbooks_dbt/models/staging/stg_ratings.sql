SELECT
    ROW_NUMBER() OVER (ORDER BY TRIM(rated_at), TRIM(user_id), TRIM(isbn), TRIM(rating))::INT AS rating_id,
    CASE
        WHEN UPPER(TRIM(isbn)) ~ '^[0-9]{1,9}$' THEN LPAD(UPPER(TRIM(isbn)), 10, '0')
        ELSE UPPER(TRIM(isbn))
    END AS isbn,
    TRIM(user_id)::INT AS user_id,
    TRIM(rating)::NUMERIC(3,1) AS rating,
    NULLIF(TRIM(rated_at), '')::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
  AND NULLIF(TRIM(user_id), '') IS NOT NULL
  AND NULLIF(TRIM(rating), '') IS NOT NULL
