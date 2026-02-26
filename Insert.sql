-- CODE: INSERT: The Basics

/*

Syntax:
INSERT INTO table_name (column1, column2, column3, ...)
VALUES (value1, value2, value3, ...);

If you are adding values for all the columns of the table, you do not need to specify the column names in the SQL query. 
However, make sure the order of the values is in the same order as the columns in the table.
 Syntax:
INSERT INTO table_name
VALUES (value1, value2, value3, ...);

*/


SELECT DATABASE();

SHOW TABLES;

CREATE TABLE cats(
	name VARCHAR(50),
	age int
);
INSERT INTO cats (age,name)
VALUES(5,'Blue Steele');

INSERT INTO cats (name,age)
VALUES("Jenkins",7);