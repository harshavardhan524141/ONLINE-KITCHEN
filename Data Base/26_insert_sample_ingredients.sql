
USE online_kitchen;

INSERT INTO ingredients
(ingredient_name, description, unit, is_available)
VALUES
('Rice', 'Raw rice used for various rice dishes.', 'GRAM', TRUE),
('Onion', 'Fresh onions used for cooking.', 'GRAM', TRUE),
('Tomato', 'Fresh tomatoes used in gravies and rice dishes.', 'GRAM', TRUE),
('Potato', 'Fresh potatoes used in different recipes.', 'GRAM', TRUE),
('Carrot', 'Fresh carrots used in vegetable dishes.', 'GRAM', TRUE),
('Green Peas', 'Fresh or frozen green peas.', 'GRAM', TRUE),
('Paneer', 'Indian cottage cheese.', 'GRAM', TRUE),
('Milk', 'Fresh milk used in cooking.', 'ML', TRUE),
('Butter', 'Butter used for cooking and flavour.', 'GRAM', TRUE),
('Cooking Oil', 'Edible cooking oil.', 'ML', TRUE),
('Ginger Garlic Paste', 'Paste made from ginger and garlic.', 'GRAM', TRUE),
('Green Chilli', 'Fresh green chilli used for spice.', 'GRAM', TRUE),
('Cumin Seeds', 'Cumin seeds used for seasoning.', 'GRAM', TRUE),
('Turmeric Powder', 'Ground turmeric used for colour and flavour.', 'GRAM', TRUE),
('Red Chilli Powder', 'Ground red chilli used for spice.', 'GRAM', TRUE),
('Garam Masala', 'Indian spice blend.', 'GRAM', TRUE),
('Salt', 'Common cooking salt.', 'GRAM', TRUE),
('Dosa Batter', 'Fermented batter used to prepare dosa.', 'GRAM', TRUE),
('Soy Sauce', 'Soy-based seasoning sauce.', 'ML', TRUE),
('Spring Onion', 'Fresh spring onions used for garnish.', 'GRAM', TRUE);

SELECT ingredient_id, ingredient_name, unit, is_available
FROM ingredients;
