WITH source AS (
    SELECT * FROM {{ source('github_raw', 'user') }}
),
cleaned AS (
    SELECT
        ID AS user_id,
        LOGIN AS username,
        NAME AS display_name,
        COMPANY,
        LOCATION,
        BIO,
        CREATED_AT,
        UPDATED_AT 
    FROM source
    WHERE id IS NOT NULL
)
SELECT * FROM cleaned