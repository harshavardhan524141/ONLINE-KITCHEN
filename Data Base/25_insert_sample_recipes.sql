
USE online_kitchen;

INSERT INTO recipes
(recipe_name, description, cuisine_type, difficulty_level, preparation_time, cooking_time, default_servings, recipe_source)
VALUES
('Vegetable Pulao', 'A flavourful rice dish prepared with mixed vegetables and spices.', 'INDIAN', 'EASY', 15, 25, 2, 'PLATFORM'),
('Paneer Butter Masala', 'A creamy paneer curry prepared with tomato gravy and Indian spices.', 'NORTH INDIAN', 'MEDIUM', 20, 30, 2, 'PLATFORM'),
('Masala Dosa', 'A crispy dosa filled with seasoned potato masala.', 'SOUTH INDIAN', 'MEDIUM', 20, 25, 2, 'PLATFORM'),
('Tomato Rice', 'A tangy rice dish prepared with tomatoes and spices.', 'SOUTH INDIAN', 'EASY', 10, 20, 2, 'PLATFORM'),
('Veg Fried Rice', 'A rice dish prepared with vegetables, sauces and seasoning.', 'INDO CHINESE', 'EASY', 15, 15, 2, 'PLATFORM');

SELECT recipe_id, recipe_name, cuisine_type, difficulty_level, recipe_source
FROM recipes;
