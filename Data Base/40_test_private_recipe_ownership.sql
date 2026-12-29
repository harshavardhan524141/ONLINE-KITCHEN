
USE online_kitchen;

SELECT
    u.full_name AS user_name,
    r.recipe_name,
    r.recipe_source,
    r.created_by_user_id
FROM users u
LEFT JOIN recipes r
    ON r.created_by_user_id = u.user_id
    AND r.recipe_source = 'USER'
WHERE u.email IN (
    'arjun.test@example.com',
    'priya.test@example.com'
)
ORDER BY u.full_name, r.recipe_name;
