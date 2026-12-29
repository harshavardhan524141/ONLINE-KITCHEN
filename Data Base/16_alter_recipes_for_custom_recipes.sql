
USE online_kitchen;

ALTER TABLE recipes
ADD COLUMN created_by_user_id INT NULL,
ADD COLUMN recipe_source VARCHAR(20) NOT NULL DEFAULT 'PLATFORM',
ADD CONSTRAINT fk_recipe_creator
FOREIGN KEY (created_by_user_id)
REFERENCES users(user_id),
ADD CONSTRAINT chk_recipe_source
CHECK (
    (recipe_source = 'PLATFORM' AND created_by_user_id IS NULL)
    OR
    (recipe_source = 'USER' AND created_by_user_id IS NOT NULL)
);

DESCRIBE recipes;
