
USE online_kitchen;

CREATE TABLE recipe_ingredients (
    recipe_ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    unit VARCHAR(30) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_recipe_ingredient_recipe
    FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id),

    CONSTRAINT fk_recipe_ingredient_ingredient
    FOREIGN KEY (ingredient_id)
    REFERENCES ingredients(ingredient_id),

    UNIQUE (recipe_id, ingredient_id)
);

SHOW TABLES;

DESCRIBE recipe_ingredients;
