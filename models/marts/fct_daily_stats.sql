WITH repositories AS (
    SELECT * FROM {{ ref('stg_repositories') }}
),
users AS (
    SELECT * FROM {{ ref('stg_users') }}
),
daily_stats AS (
    SELECT
        DATE_TRUNC('day', r.created_at) AS stat_date,
        u.display_name as owner_username,
        language,
        COUNT(*) AS repo_count,
        SUM(watchers) AS total_watchers,
        SUM(forks) AS total_forks,
        ROUND(AVG(watchers), 2) AS avg_watchers,
        ROUND(AVG(forks), 2) AS avg_forks
    FROM repositories r
    INNER JOIN users u
    ON r.owner_id = u.user_id
    WHERE language IS NOT NULL
    GROUP BY 1, 2, 3
)
SELECT * FROM daily_stats