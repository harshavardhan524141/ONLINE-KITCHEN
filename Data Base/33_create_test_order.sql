
USE online_kitchen;

INSERT INTO orders
(user_id, subscription_id, kitchen_id, session_id, order_status, delivery_address)
SELECT
    u.user_id,
    s.subscription_id,
    k.kitchen_id,
    cs.session_id,
    'PLACED',
    'TEST DELIVERY ADDRESS - NOT FOR REAL DELIVERY'
FROM users u
JOIN cooking_sessions cs
    ON cs.user_id = u.user_id
JOIN subscriptions s
    ON s.user_id = u.user_id
JOIN kitchens k
WHERE u.email = 'arjun.test@example.com'
AND cs.session_status = 'COMPLETED'
AND cs.recipe_id = (
    SELECT recipe_id
    FROM recipes
    WHERE recipe_name = 'Tomato Rice'
)
AND s.subscription_status = 'ACTIVE'
AND NOW() BETWEEN s.start_date AND s.end_date
AND s.subscription_id = (
    SELECT MAX(subscription_id)
    FROM subscriptions
    WHERE user_id = u.user_id
    AND subscription_status = 'ACTIVE'
)
AND k.kitchen_name = 'Fresh Bites Kitchen'
AND k.verification_status = 'APPROVED'
AND k.is_active = TRUE;

SELECT
    o.order_id,
    u.full_name,
    r.recipe_name,
    k.kitchen_name,
    o.order_status,
    o.delivery_address,
    o.requested_at
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN cooking_sessions cs ON o.session_id = cs.session_id
JOIN recipes r ON cs.recipe_id = r.recipe_id
JOIN kitchens k ON o.kitchen_id = k.kitchen_id
WHERE u.email = 'arjun.test@example.com'
ORDER BY o.order_id DESC;
