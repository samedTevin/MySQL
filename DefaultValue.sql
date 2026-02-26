-- CODE: Adding DEFAULT Values


-- Define a table with a DEFAULT name specified:

CREATE TABLE cats3  (    
    name VARCHAR(20) DEFAULT 'no name provided',    
    age INT DEFAULT 99  
);

-- Notice the change when you describe the table:

DESC cats3;

-- Insert a cat without a name:

INSERT INTO cats3(age) VALUES(13);

-- Or a nameless, ageless cat:

INSERT INTO cats3() VALUES();

SELECT * FROM cats3;

/*
Output:

# name, age
'no name provided', '13'
'no name provided', '99'

*/

INSERT INTO cats3(name,age) VALUES(NULL,NULL); -- DEFAULT allows us to enter null if we dont specify NOT NULL when we are creating table. 
-- So we can still manually set things to NULL if we don't specify NOT NULL.

SELECT * FROM cats3;
-- Output:
/*
# name, age
'no name provided', '13'
'no name provided', '99'
NULL NULL
*/


-- Combine NOT NULL and DEFAULT:

CREATE TABLE cats4  (    
    name VARCHAR(20) NOT NULL DEFAULT 'unnamed',    
    age INT NOT NULL DEFAULT 99 
);

DESC cats4;

INSERT INTO cats4(name,age) VALUES(NULL,NULL); -- Error Code: 1048. Column 'name' cannot be null. Because we used NOT NULL statement.

INSERT INTO cats4(name) VALUES('Marron');
INSERT INTO cats4() VALUES();

SELECT * FROM cats4;

/*
Output:

# name, age
'Marron', '99'
'unnamed', '99'
*/


