WITH stg_tags AS (
  SELECT * FROM {{ref("stg_tags")}}
),

stg_ratings AS (
    SELECT * FROM {{ref("stg_ratings")}}
)

SELECT user_id FROM stg_ratings
UNION
SELECT user_id FROM stg_tags


