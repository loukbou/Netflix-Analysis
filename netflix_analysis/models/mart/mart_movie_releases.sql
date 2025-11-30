WITH fact_ratings AS (
    SELECT * FROM {{ ref('fact_ratings') }}
),
seed_dates AS (
    SELECT * FROM {{ ref('seed_movie_release_dates') }}
)


SELECT f.*,
       CASE WHEN r.release_date IS NULL THEN 'UNKNOWN'
            ELSE 'KNOWN'
       END AS release_info_available

FROM fact_ratings f
LEFT JOIN seed_dates r
ON f.movie_id=r.movie_id
