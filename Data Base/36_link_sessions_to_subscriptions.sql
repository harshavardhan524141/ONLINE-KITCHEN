
USE online_kitchen;

ALTER TABLE cooking_sessions
ADD COLUMN subscription_id INT NULL AFTER user_id;

UPDATE cooking_sessions cs
JOIN (
    SELECT
        user_id,
        MAX(subscription_id) AS subscription_id
    FROM subscriptions
    WHERE subscription_status = 'ACTIVE'
    AND NOW() BETWEEN start_date AND end_date
    GROUP BY user_id
) s ON cs.user_id = s.user_id
SET cs.subscription_id = s.subscription_id
WHERE cs.subscription_id IS NULL;

ALTER TABLE cooking_sessions
ADD CONSTRAINT fk_cooking_session_subscription
FOREIGN KEY (subscription_id)
REFERENCES subscriptions(subscription_id);

SELECT
    cs.session_id,
    u.full_name,
    r.recipe_name,
    cs.subscription_id,
    sp.plan_name,
    cs.session_status
FROM cooking_sessions cs
JOIN users u ON cs.user_id = u.user_id
JOIN recipes r ON cs.recipe_id = r.recipe_id
LEFT JOIN subscriptions s
    ON cs.subscription_id = s.subscription_id
LEFT JOIN subscription_plans sp
    ON s.plan_id = sp.plan_id;
