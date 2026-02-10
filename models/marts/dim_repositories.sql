WITH repositories AS (
    SELECT * FROM {{ ref('stg_repositories') }}
),
users AS (
    SELECT * FROM {{ ref('stg_users') }}
)
SELECT
    repository_id,
    repository_name,
    full_name,
    u.display_name as owner_username,
    description,
    language,
    watchers,
    forks,
    r.created_at AS repo_created_at
FROM repositories r
INNER JOIN users u
ON r.owner_id = u.user_id