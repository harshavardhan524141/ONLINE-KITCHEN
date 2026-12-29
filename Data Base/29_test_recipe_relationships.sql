
USE online_kitchen;

SELECT
    r.recipe_id,
    r.recipe_name,
    i.ingredient_name,
    ri.quantity,
    ri.unit
FROM recipes r
JOIN recipe_ingredients ri
    ON r.recipe_id = ri.recipe_id
JOIN ingredients i
    ON ri.ingredient_id = i.ingredient_id
ORDER BY r.recipe_name, i.ingredient_name;

SELECT
    r.recipe_name,
    rs.step_number,
    rs.instruction,
    rs.estimated_minutes
FROM recipes r
JOIN recipe_steps rs
    ON r.recipe_id = rs.recipe_id
ORDER BY r.recipe_name, rs.step_number;
