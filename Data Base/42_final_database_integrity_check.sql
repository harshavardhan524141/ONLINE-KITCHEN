
USE online_kitchen;

SELECT 'users' AS table_name, COUNT(*) AS total_records FROM users
UNION ALL
SELECT 'recipes', COUNT(*) FROM recipes
UNION ALL
SELECT 'ingredients', COUNT(*) FROM ingredients
UNION ALL
SELECT 'recipe_ingredients', COUNT(*) FROM recipe_ingredients
UNION ALL
SELECT 'recipe_steps', COUNT(*) FROM recipe_steps
UNION ALL
SELECT 'subscriptions', COUNT(*) FROM subscriptions
UNION ALL
SELECT 'cooking_sessions', COUNT(*) FROM cooking_sessions
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'deliveries', COUNT(*) FROM deliveries;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'online_kitchen'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;

SELECT
    cs.session_id,
    cs.user_id,
    cs.subscription_id,
    s.user_id AS subscription_owner
FROM cooking_sessions cs
JOIN subscriptions s
    ON cs.subscription_id = s.subscription_id
WHERE cs.user_id <> s.user_id;

SELECT
    o.order_id,
    o.user_id AS order_user,
    cs.user_id AS session_user,
    o.subscription_id AS order_subscription,
    cs.subscription_id AS session_subscription
FROM orders o
JOIN cooking_sessions cs
    ON o.session_id = cs.session_id
WHERE o.user_id <> cs.user_id
OR o.subscription_id <> cs.subscription_id;
