
USE online_kitchen;

INSERT INTO cooking_sessions
(user_id, recipe_id, servings, session_status)
SELECT
    u.user_id,
    r.recipe_id,
    2,
    'IN_PROGRESS'
FROM users u
JOIN recipes r
WHERE u.email = 'arjun.test@example.com'
AND r.recipe_name = 'Tomato Rice';

SELECT
    cs.session_id,
    u.full_name,
    r.recipe_name,
    cs.servings,
    cs.session_status,
    cs.started_at
FROM cooking_sessions cs
JOIN users u ON cs.user_id = u.user_id
JOIN recipes r ON cs.recipe_id = r.recipe_id
WHERE u.email = 'arjun.test@example.com'
ORDER BY cs.session_id DESC;
