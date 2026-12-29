
USE online_kitchen;

UPDATE cooking_sessions
SET
    session_status = 'COMPLETED',
    completed_at = NOW()
WHERE session_id = (
    SELECT session_id
    FROM (
        SELECT session_id
        FROM cooking_sessions
        WHERE user_id = (
            SELECT user_id
            FROM users
            WHERE email = 'arjun.test@example.com'
        )
        AND recipe_id = (
            SELECT recipe_id
            FROM recipes
            WHERE recipe_name = 'Tomato Rice'
        )
        AND session_status = 'IN_PROGRESS'
        ORDER BY session_id DESC
        LIMIT 1
    ) AS latest_session
);

SELECT
    cs.session_id,
    u.full_name,
    r.recipe_name,
    cs.session_status,
    cs.started_at,
    cs.completed_at
FROM cooking_sessions cs
JOIN users u ON cs.user_id = u.user_id
JOIN recipes r ON cs.recipe_id = r.recipe_id
WHERE u.email = 'arjun.test@example.com'
AND r.recipe_name = 'Tomato Rice'
ORDER BY cs.session_id DESC;
