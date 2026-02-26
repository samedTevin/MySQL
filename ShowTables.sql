-- CODE: How Do We Know It Worked?
-- Lists all tables in the current or specified database.
SHOW tables; 

CREATE TABLE cats (
    name VARCHAR(50),
    age INT
);
 
CREATE TABLE dogs (
    name VARCHAR(50),
    breed VARCHAR(50),
    age INT
);

-- These commands help us understand the schema of a table, including column names, data types, constraints, and other attributes.
SHOW COLUMNS FROM cats;

DESC cats; 
-- OR
DESCRIBE cats;