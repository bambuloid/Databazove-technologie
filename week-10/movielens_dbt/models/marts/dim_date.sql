SELECT DISTINCT
    CAST(TO_CHAR(rated_at, 'YYYYMMDD') AS INTEGER) AS date_id,
    CAST(rated_at AS DATE) AS date,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    TO_CHAR(rated_at, 'Month') AS month_name,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week
FROM {{ ref('stg_ratings') }}