-- CODE: Multi-inserts

-- Single insert (switching order of name and age)
INSERT INTO cats (age, name)
VALUES (2,"Beth"); -- Order doesn't matter since you are following the order of column names.

-- Multiple Insert
INSERT INTO  cats (name,age)
VALUES
	("Meatball",5),
    ("Turkey",1),
    ("Patato Face",15);


SELECT * FROM cats;