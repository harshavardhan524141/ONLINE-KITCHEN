
USE online_kitchen;

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    subscription_id INT NOT NULL,
    transaction_reference VARCHAR(150) UNIQUE,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    payment_date DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_subscription
    FOREIGN KEY (subscription_id)
    REFERENCES subscriptions(subscription_id)
);

SHOW TABLES;

DESCRIBE payments;
