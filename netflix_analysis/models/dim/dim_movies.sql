WITH raw_movies AS (
    SELECT * FROM {{ ref("stg_movies") }}
)

SELECT 
    movie_id,
    SPLIT(genres, '|') AS genre_list,
    genres,
    LOWER(genres) AS genres_lower,
    TRIM(REGEXP_REPLACE(title, '\\s*\\(\\d{4}\\)$', '')) AS clean_title,
    REGEXP_SUBSTR(title, '\\d{4}') AS release_year
FROM raw_movies
