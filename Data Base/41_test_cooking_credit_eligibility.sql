
USE online_kitchen;

SELECT
    u.full_name,
    sp.plan_name,
    s.subscription_id,
    sp.cooking_limit,
    COUNT(cs.session_id) AS credits_used,
    sp.cooking_limit - COUNT(cs.session_id) AS credits_remaining,
    CASE
        WHEN s.subscription_status = 'ACTIVE'
        AND NOW() BETWEEN s.start_date AND s.end_date
        AND COUNT(cs.session_id) < sp.cooking_limit
        THEN 'ELIGIBLE'
        ELSE 'NOT ELIGIBLE'
    END AS cooking_eligibility
FROM subscriptions s
JOIN users u
    ON s.user_id = u.user_id
JOIN subscription_plans sp
    ON s.plan_id = sp.plan_id
LEFT JOIN cooking_sessions cs
    ON s.subscription_id = cs.subscription_id
WHERE u.email = 'arjun.test@example.com'
AND s.subscription_id = (
    SELECT MAX(subscription_id)
    FROM subscriptions
    WHERE user_id = u.user_id
    AND subscription_status = 'ACTIVE'
)
GROUP BY
    u.full_name,
    sp.plan_name,
    s.subscription_id,
    sp.cooking_limit,
    s.subscription_status,
    s.start_date,
    s.end_date;
