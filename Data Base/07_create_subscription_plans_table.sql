
USE online_kitchen;

CREATE TABLE subscription_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    duration_months INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    cooking_limit INT NOT NULL DEFAULT 0,
    bonus_days INT NOT NULL DEFAULT 0,
    bonus_months INT NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

DESCRIBE subscription_plans;
