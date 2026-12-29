
USE online_kitchen;

CREATE TABLE deliveries (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    partner_id INT,
    delivery_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    assigned_at DATETIME,
    picked_up_at DATETIME,
    delivered_at DATETIME,
    delivery_notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_delivery_order
    FOREIGN KEY (order_id) REFERENCES orders(order_id),

    CONSTRAINT fk_delivery_partner
    FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id)
);

SHOW TABLES;

DESCRIBE deliveries;
