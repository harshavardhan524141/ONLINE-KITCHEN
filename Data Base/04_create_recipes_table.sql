
USE online_kitchen;

CREATE TABLE recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_name VARCHAR(150) NOT NULL,
    description TEXT,
    cuisine_type VARCHAR(100),
    difficulty_level VARCHAR(30) DEFAULT 'EASY',
    preparation_time INT,
    cooking_time INT,
    default_servings INT NOT NULL DEFAULT 1,
    image_url VARCHAR(500),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

SHOW TABLES;

DESCRIBE recipes;
