
USE online_kitchen;

CREATE TABLE subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    plan_id INT NOT NULL,
    start_date DATETIME,
    end_date DATETIME,
    bonus_applied BOOLEAN NOT NULL DEFAULT FALSE,
    subscription_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_subscription_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    CONSTRAINT fk_subscription_plan
    FOREIGN KEY (plan_id)
    REFERENCES subscription_plans(plan_id)
);

SHOW TABLES;

DESCRIBE subscriptions;
