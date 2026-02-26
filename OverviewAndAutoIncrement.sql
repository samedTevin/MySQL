

-- Overview

-- NOT NULL is redundant

CREATE TABLE unique_cats(
 cat_id INT, -- It doesn't sayy NOT NULL 
 name VARCHAR(100),
 age INT,
 PRIMARY KEY(cat_id)
 );
 -- PRIMARY KEYS CAN'T BE NULL (Because that primary key constraint requires that value to be present alongside being unique.)
 
 DESC unique_cats;
 
/*

# Field, Type, Null, Key, Default, Extra
'cat_id', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(100)', 'YES', '', NULL, ''
'age', 'int', 'YES', '', NULL, ''

As you can see here, we didn't specify cat_id as NOT NULL but in table it shows us as a NO for Null field  because of being primary key.
*/
 
 INSERT INTO unique_cats(cat_id , name, age)
 VALUES(1, 'Oingo', 2);
 
INSERT INTO unique_cats(name, age)
 VALUES('Oingo', 2); -- Error Code: 1364. Field 'cat_id' doesn't have a default value (Can't be NULL)
 
 
-- CODE: Working With AUTO_INCREMENT

CREATE TABLE unique_cats3(
cat_id INT AUTO_INCREMENT, -- it will start from 1 but we can change it, it doesn't matter.
name VARCHAR(100),
age INT,
PRIMARY KEY (cat_id)
);

-- cat_id will automatically increment for each new cat inserted into the table.

INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);

INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);
INSERT INTO unique_cats3(name, age)
VALUES ('Boingo',1);


SELECT * FROM unique_cats3;

 /*
 
# cat_id, name, age
'1', 'Boingo', '1'
'2', 'Boingo', '1'
'3', 'Boingo', '1'
'4', 'Boingo', '1'
'5', 'Boingo', '1'
'6', 'Boingo', '1'
'7', 'Boingo', '1'
'8', 'Boingo', '1'
'9', 'Boingo', '1'
'10', 'Boingo', '1'
'11', 'Boingo', '1'
'12', 'Boingo', '1'
 
 */
 
-- Another option:

CREATE TABLE unique_cats4(
cat_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
age INT
);

DESC unique_cats4;

/*
# Field, Type, Null, Key, Default, Extra
'cat_id', 'int', 'NO', 'PRI', NULL, 'auto_increment'
'name', 'varchar(100)', 'YES', '', NULL, ''
'age', 'int', 'YES', '', NULL, ''
*/

INSERT INTO unique_cats4 () VALUES ();

INSERT INTO unique_cats4 () VALUES ();

INSERT INTO unique_cats4 () VALUES ();

SELECT * FROM unique_cats4;


/*

# cat_id, name, age
'1', NULL, NULL
'2', NULL, NULL
'3', NULL, NULL

*/

-- If we try to insert a cat_id manually that exists in the table, we will get an error.
INSERT INTO unique_cats4 (cat_id) VALUES (3); -- Error Code: 1062. Duplicate entry '3' for key 'unique_cats4.PRIMARY'

-- But we can manually insert a cat_id. that doesn't exist in the table, it will work
INSERT INTO unique_cats4 (cat_id) VALUES (4);

INSERT INTO unique_cats4 () VALUES (); -- The cat_id will be 5 here cuz last one was 4.


/*

# cat_id, name, age
'2', NULL, NULL
'3', NULL, NULL
'4', NULL, NULL
'5', NULL, NULL

*/

INSERT INTO unique_cats4(cat_id) VALUES(99); -- We changed the number after 5.
INSERT INTO unique_cats4 () VALUES (); -- Now we will have 100 (cat_id) due to auto increment

SELECT * FROM unique_cats4;

/*

# cat_id, name, age
'1', NULL, NULL
'2', NULL, NULL
'3', NULL, NULL
'4', NULL, NULL
'5', NULL, NULL
'99', NULL, NULL
'100', NULL, NULL

*/


