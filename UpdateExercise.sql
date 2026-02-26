-- UPDATE Exercise

SELECT * FROM cats WHERE name = 'Jackson' ;


UPDATE cats SET name = 'Jack' WHERE name = 'Jackson' ;

SELECT * FROM cats;


SELECT * FROM cats WHERE name = 'Ringo' ;

UPDATE cats SET breed = 'British Shorthair' WHERE name = 'Ringo' ;

SELECT * FROM cats;


SELECT * FROM cats WHERE breed = 'Maine Coon' ;

UPDATE cats SET age = 12 WHERE breed = 'Maine Coon';

SELECT * FROM cats;
