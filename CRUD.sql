
-- CRUD 
-- C: CREATE  R: READ U: UPDATE D: DELETE


-- C: CREATE

SHOW TABLES;

-- Drop the current cats table (if you have one)
DROP TABLE cats;

-- Create the new cats table:


CREATE TABLE cats (
	cat_id INT AUTO_INCREMENT,
    name VARCHAR(100),
    breed VARCHAR(100),
    age INT,
    PRIMARY KEY (cat_id)
    );
    
DESC cats;


-- Insert some cats:

INSERT INTO cats(name, breed, age) 
VALUES ('Ringo', 'Tabby', 4),
       ('Cindy', 'Maine Coon', 10),
       ('Dumbledore', 'Maine Coon', 11),
       ('Egg', 'Persian', 4),
       ('Misty', 'Tabby', 13),
       ('George Michael', 'Ragdoll', 9),
       ('Jackson', 'Sphynx', 7);
       
       
SELECT * FROM cats;

-- CRUD

-- R: READ

-- How to we retrieve and search data ?

-- Answer: We are using SELECT command to do this job.
-- For example:

-- To get all the columns:

SELECT * FROM cats;



-- To only get the age column:

SELECT age FROM cats;



-- To select multiple specific columns:

SELECT name, breed FROM cats;

-- The WHERE Clause

-- We'll use WHERE all the time. Not just to SELECT.



-- Use where to specify a condition:

SELECT * FROM cats WHERE age = 4;

       

SELECT * FROM cats WHERE name ='Egg';


-- Why do these bottom codes return the same result?

SELECT * FROM cats WHERE name = 'Egg' ;


SELECT * FROM cats WHERE name = 'egg' ;


SELECT * FROM cats WHERE name = 'EgG' ;

-- These queries return the same result because SQL string comparisons are often case-insensitive by default, depending on:

-- The database system you use (MySQL, PostgreSQL, etc.)
-- The collation setting of the column (rules for character comparison)

/*

Examples by Database:

MySQL
Default collation: utf8mb4_general_ci
ci stands for case-insensitive
→ So 'Egg' = 'egg' = 'EgG' is considered equal

PostgreSQL
String comparison is usually case-sensitive
To do a case-insensitive search, you must use ILIKE:


How to force case-sensitive search in MySQL?

SELECT * FROM cats
WHERE name COLLATE utf8mb4_bin = 'Egg';

*/

-- Aliases 
-- easier to read results

-- Use 'AS' to alias a column in your results 
-- (it doesn't actually change the name of the column in the table)

SELECT cat_id AS id, name FROM cats;

SELECT name as kittyName FROM cats;


-- As you can see here, the name will not change permanently ( its temporary action)
DESC cats;

SELECT cat_id,name FROM cats;

-- CRUD
-- U: Update

-- How do we alter (update) existing data

SET SQL_SAFE_UPDATES = 0;

-- CODE: Updating DataEmployees

-- It updates all data because we don't specify any condition 
-- ( It's not used often,usually we are using WHERE Clause with UPDATE command)
UPDATE Employees SET last_name = 'roosterberd';

SELECT * FROM Employees; 


UPDATE Employees  SET current_status = 'laid-off', last_name = 'who cares';

SELECT * FROM Employees; 


-- We are using this way most of the time (with WHERE): 

-- Change tabby cats to shorthair:

UPDATE cats SET breed='Shorthair' WHERE breed='Tabby';

SELECT * FROM cats;

-- Another update:

UPDATE cats SET age=14 WHERE name='Misty';

SELECT * FROM cats;

-- A Good Rule of Thumb

-- Try SELECTing before you UPDATE

-- To prevent unexpected updates, SELECT whatever you are trying to update before you actually perform the UPDATE.


SELECT * FROM cats WHERE name = 'Misty' ;

-- We are SELECTing because maybe there's more than one cat called Misty or maybe they have the same birthday on the same day.

UPDATE cats SET age = 14 WHERE name = 'Misty' ;

-- The point is that instead of just diving right into an update, and the same will go for a deletion as well when we get there,
-- I RECOMMEND SELECTING, testing out your WHERE clause, make sure you are getting the data you're expecting to update or you're expecting to delete before you perform those operations.alte
-- We don't have to do do that, but just RECOMMENDATION.

-- CRUD
-- D: Delete

-- Delete all cats with name of 'Egg':

SELECT * FROM cats WHERE name = 'Egg';

DELETE FROM cats WHERE name='Egg';

SELECT * FROM cats WHERE 'Egg'; -- It doesn't exist anymore.



-- Delete all rows in the cats table:

SELECT * FROM Employees;

DELETE FROM Employees;

SELECT * FROM  Employees; -- The table is fully empty now but the table still exists.

 DESC Employees; -- Proof of the table still exists.
 
 
 -- ! Note: Always run SELECT first to double check ( Same way as UPDATE)