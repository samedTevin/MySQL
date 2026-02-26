-- CODE: Working With NOT NULL

INSERT INTO cats (name)
VALUES("Todd");

SELECT * FROM cats; -- name : Todd age: NULL

/*
'Blue Steele','5'
'Jenkins','7'
'Meatball','5'
'Turkey','1'
'Patato Face','15'
'Beth','2'
'Todd',NULL
*/



INSERT INTO cats ()
VALUES();

SELECT * FROM cats; -- name : NULL age: NULL

/*
'Blue Steele','5'
'Jenkins','7'
'Meatball','5'
'Turkey','1'
'Patato Face','15'
'Beth','2'
'Todd',NULL
 NULL,NULL
*/

DESC cats;
/*
# Field, Type, Null, Key, Default, Extra
'name','varchar(50)','YES','',NULL,''
'age','int','YES','',NULL,''
*/



-- Using NOT NULL:

CREATE TABLE cats2(
	name VARCHAR(50) NOT NULL,
    age INT NOT NULL
    );

DESC cats2;
/*
# Field, Type, Null, Key, Default, Extra
'name','varchar(50)','NO','',NULL,''
'age','int','NO','',NULL,''
*/
    
INSERT INTO cats2 (name)
VALUES("Bilbo");	

-- Error Code: 1364. Field 'age' doesn't have a default value	0.0024 sec


SELECT * FROM cats2; -- 0 row(s) returned. Empty table.

INSERT INTO cats2 (age)
VALUES(19); 

-- Error Code: 1364. Field 'name' doesn't have a default value

SELECT * FROM cats2; -- 0 row(s) returned. Empty table.

INSERT INTO cats2 (name,age)
VALUES("Bilbo",19);

SELECT * FROM cats2; 
-- # name, age
-- 'Bilbo', '19'





