{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['isbn']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT
    r.rating_id,
    COALESCE(u.user_id, -1) AS user_id,
    COALESCE(b.isbn, 'UNKNOWN') AS isbn,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id,
    r.rating
FROM {{ ref('stg_ratings') }} r
LEFT JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
LEFT JOIN {{ ref('dim_book') }} b ON b.isbn = r.isbn