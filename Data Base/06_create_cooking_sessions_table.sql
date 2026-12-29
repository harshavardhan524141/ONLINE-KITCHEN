
USE online_kitchen;

CREATE TABLE cooking_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    recipe_id INT NOT NULL,
    servings INT NOT NULL DEFAULT 1,
    session_status VARCHAR(30) NOT NULL DEFAULT 'IN_PROGRESS',
    started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    completed_at DATETIME,

    CONSTRAINT fk_cooking_session_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    CONSTRAINT fk_cooking_session_recipe
    FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id)
);

SHOW TABLES;

DESCRIBE cooking_sessions;
