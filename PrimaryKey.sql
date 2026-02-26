-- CODE: Introducing Primary Keys

-- Primary key (A Unique Identifier):

-- Primary key is going to be some column that's used as a unique identifier for each individual row.
-- So they have to be unique within table.


-- One way of specifying a PRIMARY KEY
CREATE TABLE unique_cats(
 cat_id INT NOT NULL PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 age INT NOT NULL
 );
 
 -- Another option:
 
 CREATE TABLE unique_cats2 (
	cat_id INT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    PRIMARY KEY (cat_id)
);

 
 DESC unique_cats;
 
 DESC unique_cats2;
 
 /*
 
# Field, Type, Null, Key, Default, Extra
'cat_id', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(100)', 'NO', '', NULL, ''
'age', 'int', 'NO', '', NULL, ''

-- Another option:

# Field, Type, Null, Key, Default, Extra
'cat_id', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(100)', 'NO', '', NULL, ''
'age', 'int', 'NO', '', NULL, ''




As you can see here, cat_id field has PRI on KEY column. Other fields are empty.
 
 */
 
INSERT INTO unique_cats(cat_id ,name, age)
VALUES(1, "Bingo", 2);

INSERT INTO unique_cats(cat_id ,name, age)
VALUES(1, "Bongo", 3); -- Error Code: 1062. Duplicate entry '1' for key 'unique_cats.PRIMARY'


SELECT * FROM unique_cats;

-- We can't see second row  that we tried to insert.
-- # cat_id, name, age
-- '1', 'Bingo', '2'


INSERT INTO unique_cats(cat_id ,name, age)
VALUES(2, "Bongo", 3);

INSERT INTO unique_cats(cat_id ,name, age)
VALUES(3, "Bongo", 3);

-- There is nothing stopping you by the way, from just jumping to 999 or -99.
-- It's not a constraint that says this thing has to go up by one. Instead it says it's a primary key and it has to be unique.

 INSERT INTO unique_cats(cat_id ,name, age)
VALUES(999, "Bongo", 3);

SELECT * FROM unique_cats;

/*

# cat_id, name, age
'1', 'Bingo', '2'
'2', 'Bongo', '3'
'3', 'Bongo', '3'
'999', 'Bongo', '3'


*/