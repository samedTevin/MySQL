-- CRUD CHALLENGE
-- SPRING CLEANING ( THE ANNUAL CLOSET INVENTORY )

-- CREATE 
CREATE DATABASE shirts_db;

USE shirts_db;

show databases;

select database();

CREATE TABLE shirts(

shirt_id INT AUTO_INCREMENT PRIMARY KEY,
article VARCHAR(100),
color VARCHAR(100),
shirt_size VARCHAR(10),
last_worn INT

);

INSERT INTO shirts (article, color, shirt_size, last_worn)
VALUES
('t-shirt','white','S',10),
('t-shirt','green','S',200),
('polo shirt','black','M',10),
('tank top','blue','S',50),
('t-shirt','pink','S',0),
('polo shirt','red','M',5),
('tank top','white','S',200),
('tank top','blue','M',15);

INSERT INTO shirts (article, color, shirt_size, last_worn)
VALUES
('polo shirt', 'purple', 'M', 50);

-- READ

SELECT article,color FROM shirts;

SELECT  article,color,shirt_size,last_worn FROM shirts
WHERE shirt_size = 'M';

-- UPDATE

SET SQL_SAFE_UPDATES = 0;

UPDATE shirts SET shirt_size = 'L' WHERE article = 'polo shirt';

UPDATE shirts SET last_worn = 0 WHERE last_worn = 15;

UPDATE shirts SET shirt_size = 'XS', color = 'off white' WHERE color = 'white';

-- DELETE

DELETE  FROM shirts WHERE last_worn = '200';

DELETE FROM shirts WHERE article = 'tank top';

DELETE FROM shirts;

DROP TABLE shirts;

SHOW TABLES;


