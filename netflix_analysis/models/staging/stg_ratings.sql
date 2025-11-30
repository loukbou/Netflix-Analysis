{{
  config(
    materialized='table'
  )
}}
-- we changed the materilisation type so we can
-- insert some values to test incremental load of fct_ratings table

WITH raw_ratings AS (
    SELECT * FROM MOVIELENS.RAW.RAW_RATINGS
)

SELECT
  userId AS user_id,
  movieId AS movie_id,
  rating,
  TO_TIMESTAMP_LTZ(timestamp) AS rating_timestamp
FROM raw_ratings