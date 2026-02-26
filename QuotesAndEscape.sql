-- CODE: Quotes and Escape

-- You can use single or double quotes in MySql but in general using single quotes is suitable for other sql typed databases.alter


CREATE TABLE shops(
name VARCHAR(50)
);

INSERT INTO shops (name)
VALUES('shoe emporium');


-- INSERT INTO shops ( name)
-- VALUES('mario's pizza');  This command is not valid because we are using single quote between single quotes.
-- To solve this problem:

INSERT INTO shops (name)
VALUES('mario\'s pizza');

-- OR

INSERT INTO shops (name)
VALUES("Emma\'s burger");

-- Both options are fine. But use the first option usually due to suitable code for other databases.

SELECT * FROM shops;

-- We can use " Paul said : \"Hahahaha\" " in the same way.

INSERT INTO shops (name)
VALUES("Paul said : \"Hahahaha\" ");


-- Also, there is another way to solve this problem:
-- Use double quote if the text has single quote or use single quotes if the text has double quote:
INSERT INTO shops (name)
VALUES('Paul said : \"Hahahaha\" ');

INSERT INTO shops (name)
VALUES("Emma\'s burger");