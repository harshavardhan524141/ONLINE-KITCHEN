USE online_kitchen;

ALTER TABLE subscription_plans
ADD COLUMN cooking_limit INT NOT NULL DEFAULT 0
AFTER price;