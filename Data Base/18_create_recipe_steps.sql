
USE online_kitchen;

CREATE TABLE recipe_steps (
    step_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    step_number INT NOT NULL,
    instruction TEXT NOT NULL,
    estimated_minutes INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_recipe_step_recipe
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id),

    UNIQUE (recipe_id, step_number)
);

SHOW TABLES;

DESCRIBE recipe_steps;
