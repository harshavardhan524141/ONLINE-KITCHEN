
USE online_kitchen;

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 200, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Vegetable Pulao'
AND i.ingredient_name = 'Rice';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 50, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Vegetable Pulao'
AND i.ingredient_name = 'Onion';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 50, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Vegetable Pulao'
AND i.ingredient_name = 'Carrot';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 100, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Paneer Butter Masala'
AND i.ingredient_name = 'Paneer';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 100, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Paneer Butter Masala'
AND i.ingredient_name = 'Tomato';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 30, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Paneer Butter Masala'
AND i.ingredient_name = 'Butter';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 200, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Masala Dosa'
AND i.ingredient_name = 'Dosa Batter';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 100, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Masala Dosa'
AND i.ingredient_name = 'Potato';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 200, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Tomato Rice'
AND i.ingredient_name = 'Rice';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 100, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Tomato Rice'
AND i.ingredient_name = 'Tomato';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 200, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Veg Fried Rice'
AND i.ingredient_name = 'Rice';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 50, 'GRAM'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Veg Fried Rice'
AND i.ingredient_name = 'Carrot';

INSERT INTO recipe_ingredients
(recipe_id, ingredient_id, quantity, unit)
SELECT r.recipe_id, i.ingredient_id, 30, 'ML'
FROM recipes r, ingredients i
WHERE r.recipe_name = 'Veg Fried Rice'
AND i.ingredient_name = 'Soy Sauce';

SELECT
    r.recipe_name,
    i.ingredient_name,
    ri.quantity,
    ri.unit
FROM recipe_ingredients ri
JOIN recipes r ON ri.recipe_id = r.recipe_id
JOIN ingredients i ON ri.ingredient_id = i.ingredient_id
ORDER BY r.recipe_name, i.ingredient_name;
