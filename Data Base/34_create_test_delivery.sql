
USE online_kitchen;

INSERT INTO deliveries
(order_id, partner_id, delivery_status, assigned_at)
SELECT
    o.order_id,
    dp.partner_id,
    'ASSIGNED',
    NOW()
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN delivery_partners dp ON dp.availability_status = 'OFFLINE'
JOIN users pu ON dp.user_id = pu.user_id
WHERE u.email = 'arjun.test@example.com'
AND pu.email = 'kiran.partner@example.com'
AND o.order_status = 'PLACED'
AND o.order_id = (
    SELECT MAX(order_id)
    FROM orders
    WHERE user_id = u.user_id
)
AND dp.verification_status = 'APPROVED'
AND NOT EXISTS (
    SELECT 1
    FROM deliveries d
    WHERE d.order_id = o.order_id
);
    
SELECT
    d.delivery_id,
    o.order_id,
    u.full_name AS customer_name,
    pu.full_name AS delivery_partner,
    d.delivery_status,
    d.assigned_at
FROM deliveries d
JOIN orders o ON d.order_id = o.order_id
JOIN users u ON o.user_id = u.user_id
JOIN delivery_partners dp ON d.partner_id = dp.partner_id
JOIN users pu ON dp.user_id = pu.user_id
WHERE u.email = 'arjun.test@example.com'
ORDER BY d.delivery_id DESC;
