
USE online_kitchen;

UPDATE deliveries
SET
    delivery_status = 'PICKED_UP',
    picked_up_at = NOW()
WHERE delivery_id = (
    SELECT delivery_id
    FROM (
        SELECT d.delivery_id
        FROM deliveries d
        JOIN orders o ON d.order_id = o.order_id
        JOIN users u ON o.user_id = u.user_id
        WHERE u.email = 'arjun.test@example.com'
        ORDER BY d.delivery_id DESC
        LIMIT 1
    ) AS latest_delivery
)
AND delivery_status = 'ASSIGNED';

UPDATE deliveries
SET
    delivery_status = 'DELIVERED',
    delivered_at = NOW()
WHERE delivery_id = (
    SELECT delivery_id
    FROM (
        SELECT d.delivery_id
        FROM deliveries d
        JOIN orders o ON d.order_id = o.order_id
        JOIN users u ON o.user_id = u.user_id
        WHERE u.email = 'arjun.test@example.com'
        ORDER BY d.delivery_id DESC
        LIMIT 1
    ) AS latest_delivery
)
AND delivery_status = 'PICKED_UP';

UPDATE orders
SET order_status = 'DELIVERED'
WHERE order_id = (
    SELECT order_id
    FROM (
        SELECT o.order_id
        FROM orders o
        JOIN users u ON o.user_id = u.user_id
        WHERE u.email = 'arjun.test@example.com'
        ORDER BY o.order_id DESC
        LIMIT 1
    ) AS latest_order
)
AND order_status = 'PLACED';

SELECT
    o.order_id,
    r.recipe_name,
    o.order_status,
    d.delivery_status,
    d.assigned_at,
    d.picked_up_at,
    d.delivered_at
FROM orders o
JOIN cooking_sessions cs ON o.session_id = cs.session_id
JOIN recipes r ON cs.recipe_id = r.recipe_id
JOIN deliveries d ON d.order_id = o.order_id
WHERE o.order_id = (
    SELECT MAX(order_id)
    FROM orders
);
