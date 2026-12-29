
USE online_kitchen;

INSERT INTO kitchens
(kitchen_name, email, phone, address, city, state, postal_code, verification_status, is_active)
VALUES
('Fresh Bites Kitchen', 'freshbites.test@example.com', '9111111111', 'MVP Colony', 'Visakhapatnam', 'Andhra Pradesh', '530017', 'APPROVED', TRUE),
('Home Chef Kitchen', 'homechef.test@example.com', '9222222222', 'Madhurawada', 'Visakhapatnam', 'Andhra Pradesh', '530048', 'APPROVED', TRUE);

SELECT * FROM kitchens;
