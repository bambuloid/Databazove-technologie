WITH seconds AS (
    SELECT
        (TIME '00:00:00' + (s * INTERVAL '1 second'))::TIME AS rated_time
    FROM generate_series(0, 86399) AS s
)
SELECT
    (
        EXTRACT(HOUR FROM rated_time)::INT * 10000
        + EXTRACT(MINUTE FROM rated_time)::INT * 100
        + EXTRACT(SECOND FROM rated_time)::INT
    ) AS time_id,
    rated_time,
    EXTRACT(HOUR FROM rated_time)::INT AS hour,
    EXTRACT(MINUTE FROM rated_time)::INT AS minute,
    EXTRACT(SECOND FROM rated_time)::INT AS second,
    CASE
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 5 AND 11 THEN 'morning'
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 12 AND 16 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 17 AND 20 THEN 'evening'
        ELSE 'night'
    END AS time_of_day
FROM seconds