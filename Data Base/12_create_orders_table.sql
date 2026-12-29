
USE online_kitchen;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    subscription_id INT NOT NULL,
    kitchen_id INT,
    session_id INT NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PLACED',
    delivery_address TEXT NOT NULL,
    requested_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_order_user
    FOREIGN KEY (user_id) REFERENCES users(user_id),

    CONSTRAINT fk_order_subscription
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id),

    CONSTRAINT fk_order_kitchen
    FOREIGN KEY (kitchen_id) REFERENCES kitchens(kitchen_id),

    CONSTRAINT fk_order_session
    FOREIGN KEY (session_id) REFERENCES cooking_sessions(session_id)
);

SHOW TABLES;

DESCRIBE orders;
