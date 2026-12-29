
USE online_kitchen;

CREATE TABLE delivery_partners (
    partner_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    vehicle_type VARCHAR(50),
    vehicle_registration VARCHAR(30) UNIQUE,
    license_number VARCHAR(50) UNIQUE,
    verification_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    availability_status VARCHAR(20) NOT NULL DEFAULT 'OFFLINE',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_delivery_partner_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);

SHOW TABLES;

DESCRIBE delivery_partners;
