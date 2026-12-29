
USE online_kitchen;

INSERT INTO users
(full_name, email, password_hash, phone, role)
VALUES
('Kiran Kumar', 'kiran.partner@example.com', 'TEMP_HASH_4', '9333333333', 'DELIVERY_PARTNER'),
('Suresh Reddy', 'suresh.partner@example.com', 'TEMP_HASH_5', '9444444444', 'DELIVERY_PARTNER');

SELECT user_id, full_name, email, phone, role
FROM users;
