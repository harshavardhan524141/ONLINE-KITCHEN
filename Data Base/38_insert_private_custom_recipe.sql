
USE online_kitchen;

INSERT INTO recipes
(
    recipe_name,
    description,
    cuisine_type,
    difficulty_level,
    preparation_time,
    cooking_time,
    default_servings,
    created_by_user_id,
    recipe_source
)
SELECT
    'Arjun Special Tomato Pasta',
    'A personally created tomato pasta recipe.',
    'ITALIAN',
    'EASY',
    10,
    20,
    2,
    user_id,
    'USER'
FROM users
WHERE email = 'arjun.test@example.com'
AND role = 'CUSTOMER';

SELECT
    r.recipe_id,
    r.recipe_name,
    u.full_name AS created_by,
    r.recipe_source,
    r.created_at
FROM recipes r
JOIN users u
    ON r.created_by_user_id = u.user_id
WHERE r.recipe_source = 'USER';
