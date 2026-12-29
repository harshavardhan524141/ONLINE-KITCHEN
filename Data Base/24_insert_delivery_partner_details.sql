
USE online_kitchen;

INSERT INTO delivery_partners
(user_id, vehicle_type, vehicle_registration, license_number, verification_status, availability_status)
SELECT user_id, 'BIKE', 'AP31TEST001', 'DLTEST001', 'APPROVED', 'OFFLINE'
FROM users
WHERE email = 'kiran.partner@example.com';

INSERT INTO delivery_partners
(user_id, vehicle_type, vehicle_registration, license_number, verification_status, availability_status)
SELECT user_id, 'BIKE', 'AP31TEST002', 'DLTEST002', 'APPROVED', 'OFFLINE'
FROM users
WHERE email = 'suresh.partner@example.com';

SELECT * FROM delivery_partners;
