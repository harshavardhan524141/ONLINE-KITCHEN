
USE online_kitchen;

INSERT INTO custom_recipe_ingredients
(recipe_id, ingredient_name, quantity, unit)
SELECT
    recipe_id,
    'Homemade Tomato Sauce',
    100,
    'GRAM'
FROM recipes
WHERE recipe_name = 'Arjun Special Tomato Pasta'
AND recipe_source = 'USER'
AND created_by_user_id = (
    SELECT user_id
    FROM users
    WHERE email = 'arjun.test@example.com'
);

INSERT INTO custom_recipe_ingredients
(recipe_id, ingredient_name, quantity, unit)
SELECT
    recipe_id,
    'Italian Herb Mix',
    10,
    'GRAM'
FROM recipes
WHERE recipe_name = 'Arjun Special Tomato Pasta'
AND recipe_source = 'USER'
AND created_by_user_id = (
    SELECT user_id
    FROM users
    WHERE email = 'arjun.test@example.com'
);

SELECT
    r.recipe_name,
    r.recipe_source,
    u.full_name AS recipe_owner,
    cri.ingredient_name,
    cri.quantity,
    cri.unit
FROM custom_recipe_ingredients cri
JOIN recipes r
    ON cri.recipe_id = r.recipe_id
JOIN users u
    ON r.created_by_user_id = u.user_id
WHERE r.recipe_name = 'Arjun Special Tomato Pasta';
