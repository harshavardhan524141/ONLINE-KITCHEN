
USE online_kitchen;

CREATE TABLE custom_recipe_ingredients (
    custom_ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    ingredient_name VARCHAR(150) NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    unit VARCHAR(30) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_custom_ingredient_recipe
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id)
);

SHOW TABLES;

DESCRIBE custom_recipe_ingredients;
