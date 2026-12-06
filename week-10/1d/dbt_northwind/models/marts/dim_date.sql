SELECT DISTINCT
    CAST(TO_CHAR(orderdate, 'YYYYMMDD') AS integer) AS dateid,
    CAST(orderdate AS date)                         AS date,
    EXTRACT(YEAR FROM orderdate)::int               AS year,
    EXTRACT(QUARTER FROM orderdate)::int            AS quarter,
    EXTRACT(MONTH FROM orderdate)::int              AS month,
    TRIM(TO_CHAR(orderdate, 'Month'))               AS monthname,
    EXTRACT(DAY FROM orderdate)::int                AS day
FROM {{ ref('stg_orders') }}