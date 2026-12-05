WITH movie_genres AS (
    SELECT
        gm.movie_id,
        STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name) AS genre_name
    FROM {{ ref('stg_genres_movies') }} gm
    JOIN {{ ref('stg_genres') }} g
        ON g.genre_id = gm.genre_id
    GROUP BY gm.movie_id
)
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COALESCE(mg.genre_name, 'unknown') AS genre_name
FROM {{ ref('stg_movies') }} m
LEFT JOIN movie_genres mg ON mg.movie_id = m.movie_id