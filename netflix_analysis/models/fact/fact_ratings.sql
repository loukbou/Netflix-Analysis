{{ 
    config(
        materialized='incremental',
        schema_on_change='fail'
    ) 
}}

WITH stg_ratings AS (
    SELECT * FROM {{ ref("stg_ratings") }}
)

SELECT
    user_id,
    movie_id,
    rating,
    rating_timestamp
FROM stg_ratings
WHERE rating IS NOT NULL

{% if is_incremental() %}
  AND rating_timestamp > (SELECT MAX(rating_timestamp) FROM {{ this }})
{% endif %}