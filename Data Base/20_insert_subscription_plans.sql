USE online_kitchen;

INSERT INTO subscription_plans
(plan_name, duration_months, price, cooking_limit, bonus_days, bonus_months)
VALUES
('MONTHLY', 1, 3999.00, 20, 7, 0),
('YEARLY', 12, 39999.00, 240, 0, 1);

SELECT * FROM subscription_plans;