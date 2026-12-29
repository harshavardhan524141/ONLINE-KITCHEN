
USE online_kitchen;

INSERT INTO users
(full_name, email, password_hash, phone, role)
VALUES
('Arjun Kumar', 'arjun.test@example.com', 'TEMP_HASH_1', '9000000001', 'CUSTOMER'),
('Priya Sharma', 'priya.test@example.com', 'TEMP_HASH_2', '9000000002', 'CUSTOMER'),
('Rahul Verma', 'rahul.test@example.com', 'TEMP_HASH_3', '9000000003', 'CUSTOMER');

SELECT user_id, full_name, email, phone, role
FROM users;
