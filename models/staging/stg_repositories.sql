WITH source AS (
    SELECT * FROM {{ source('github_raw', 'repository') }}
),
cleaned AS (
    SELECT
        ID AS repository_id,
        NAME AS repository_name,
        FULL_NAME,
        DESCRIPTION ,
        LANGUAGE,
        CREATED_AT,
        WATCHERS_COUNT as watchers,
        FORKS_COUNT as forks,
        OWNER_ID,
        PRIVATE
    FROM source
    WHERE id IS NOT NULL
)
SELECT * FROM cleaned