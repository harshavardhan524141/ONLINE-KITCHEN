
USE online_kitchen;

INSERT INTO subscriptions
(user_id, plan_id, start_date, end_date, bonus_applied, subscription_status)
SELECT
    u.user_id,
    sp.plan_id,
    NOW(),
    DATE_ADD(
        DATE_ADD(NOW(), INTERVAL sp.duration_months MONTH),
        INTERVAL (sp.bonus_days + sp.bonus_months * 30) DAY
    ),
    TRUE,
    'ACTIVE'
FROM users u
JOIN subscription_plans sp
WHERE u.email = 'arjun.test@example.com'
AND sp.plan_name = 'MONTHLY';

SELECT
    u.full_name,
    sp.plan_name,
    sp.price,
    s.start_date,
    s.end_date,
    s.bonus_applied,
    s.subscription_status
FROM subscriptions s
JOIN users u ON s.user_id = u.user_id
JOIN subscription_plans sp ON s.plan_id = sp.plan_id
WHERE u.email = 'arjun.test@example.com';
