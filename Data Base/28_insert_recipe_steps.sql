
USE online_kitchen;

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 1, 'Wash and rinse the rice thoroughly.', 3
FROM recipes WHERE recipe_name = 'Vegetable Pulao';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 2, 'Chop the vegetables into small pieces.', 5
FROM recipes WHERE recipe_name = 'Vegetable Pulao';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 3, 'Cook the rice with vegetables and spices until done.', 20
FROM recipes WHERE recipe_name = 'Vegetable Pulao';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 1, 'Wash and chop the tomatoes.', 5
FROM recipes WHERE recipe_name = 'Tomato Rice';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 2, 'Prepare the tomato masala with spices.', 10
FROM recipes WHERE recipe_name = 'Tomato Rice';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 3, 'Add cooked rice and mix thoroughly.', 5
FROM recipes WHERE recipe_name = 'Tomato Rice';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 1, 'Wash and prepare the vegetables.', 5
FROM recipes WHERE recipe_name = 'Veg Fried Rice';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 2, 'Heat oil and stir-fry the vegetables.', 5
FROM recipes WHERE recipe_name = 'Veg Fried Rice';

INSERT INTO recipe_steps
(recipe_id, step_number, instruction, estimated_minutes)
SELECT recipe_id, 3, 'Add cooked rice and soy sauce, then mix well.', 5
FROM recipes WHERE recipe_name = 'Veg Fried Rice';

SELECT
    r.recipe_name,
    rs.step_number,
    rs.instruction,
    rs.estimated_minutes
FROM recipe_steps rs
JOIN recipes r ON rs.recipe_id = r.recipe_id
ORDER BY r.recipe_name, rs.step_number;
