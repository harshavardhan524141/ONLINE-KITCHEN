
USE online_kitchen;

SELECT
    u.full_name,
    sp.plan_name,
    sp.cooking_limit,
    s.subscription_id,
    COUNT(cs.session_id) AS credits_used,
    sp.cooking_limit - COUNT(cs.session_id) AS credits_remaining
FROM subscriptions s
JOIN users u
    ON s.user_id = u.user_id
JOIN subscription_plans sp
    ON s.plan_id = sp.plan_id
LEFT JOIN cooking_sessions cs
    ON s.subscription_id = cs.subscription_id
WHERE u.email = 'arjun.test@example.com'
GROUP BY
    u.full_name,
    sp.plan_name,
    sp.cooking_limit,
    s.subscription_id;
