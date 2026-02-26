-- Constraints & ALTER TABLE

CREATE DATABASE constraints_database;

USE constraints_database;

-- UNIQUE Constraint

CREATE TABLE contacts(
	name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
);

INSERT INTO contacts (name, phone)
VALUES ('billybob', '878655789');

INSERT INTO contacts (name, phone) -- Error Code: 1062. Duplicate entry '878655789' for key 'contacts.phone'
VALUES ('timmytim', '878655789');

INSERT INTO contacts (name, phone)
VALUES ('billybob', '978655789');

SELECT * FROM contacts;

-- CHECK Constraint

CREATE TABLE users(
	username VARCHAR(100) NOT NULL,
    age INT CHECK (age > 0)
);
    
INSERT INTO users (username, age)
VALUES ('bluecat', 50);

INSERT INTO users (username, age) -- Error Code: 3819. Check constraint 'users_chk_1' is violated.
VALUES ('colt', -2);

SELECT * FROM users;

CREATE table palindromes(
 word VARCHAR(100) CHECK(REVERSE(word) = word)
 );
 
INSERT INTO palindromes (word)
VALUES ('racecar');

INSERT INTO palindromes (word) -- Error Code: 3819. Check constraint 'palindromes_chk_1' is violated.
VALUES ('mommy');
 
 SELECT * FROM palindromes;


-- Named Constraints

CREATE TABLE users2(
	username VARCHAR(100) NOT NULL,
    age INT,
    CONSTRAINT age_not_negative CHECK (age >= 0)
);

INSERT INTO users2 (username, age)
VALUES ('steel', 50);

INSERT INTO users2 (username, age) -- Error Code: 3819. Check constraint 'age_not_negative' is violated.
VALUES ('myfriend', -5);

SELECT * FROM users2;

CREATE TABLE palindromes2(
  word VARCHAR(100),
  CONSTRAINT word_is_palindrome CHECK(REVERSE(word) = word)
);

INSERT INTO palindromes2 (word)
VALUES ('racecar');

INSERT INTO palindromes2 (word) -- Error Code: 3819. Check constraint 'word_is_palindrome' is violated.
VALUES ('number');

SELECT * FROM palindromes2;

-- Multiple Column Constraints

CREATE TABLE companies(
	name VARCHAR(250) NOT NULL,
    address VARCHAR(250) NOT NULL,
    CONSTRAINT name_address UNIQUE(name, address)
);

INSERT INTO companies (name, address)
VALUES ('blackbird auto', '123 spruce');

INSERT INTO companies (name, address)
VALUES ('luigies Pizza', '123 spruce');

INSERT INTO companies (name, address) -- Error Code: 1062. Duplicate entry 'blackbird auto-123 spruce' for key 'companies.name_address'
VALUES ('blackbird auto', '123 spruce');

SELECT * FROM companies;

CREATE TABLE houses(
	purchase_price INT NOT NULL,
    sale_price INT NOT NULL,
    CONSTRAINT sprice_gt_pprice CHECK(sale_price >= purchase_price)
);

INSERT INTO houses (purchase_price, sale_price)
VALUES (100, 200);

INSERT INTO houses (purchase_price, sale_price) -- Error Code: 3819. Check constraint 'sprice_gt_pprice' is violated.
VALUES (300, 250);

SELECT * FROM houses;


-- ALTER TABLE

-- ALTER TABLE: Adding Columns

ALTER TABLE companies
ADD COLUMN phone VARCHAR(15); -- It adds null to phone column.

ALTER TABLE companies
ADD COLUMN employee_count INT NOT NULL; -- For integer it adds 0 and for string it adds ''.

ALTER TABLE companies
ADD COLUMN employee_position VARCHAR(15) NOT NULL; -- Empty string

ALTER TABLE companies
ADD COLUMN mail VARCHAR(15) NOT NULL DEFAULT 'none'; -- Mail is now none as a default choice

-- Note: ADD [COLUMN] --> COLUMN is optional.
SELECT * FROM companies;

-- ALTER TABLE: Dropping Columns

ALTER TABLE companies
DROP COLUMN phone; -- COLUMN is optional.

ALTER TABLE companies
DROP COLUMN mail;

DESC companies;

SELECT * FROM companies;


-- ALTER TABLE: Renaming

-- Renaming table
RENAME TABLE companies TO suppliers; -- First way

ALTER TABLE suppliers RENAME TO companies; -- Second way

-- Renaming column

ALTER TABLE companies
RENAME COLUMN name TO company_name; -- COLUMN is not optional.

SELECT * FROM companies;


-- ALTER TABLE: Modifying Columns

ALTER TABLE companies
MODIFY company_name VARCHAR(100) DEFAULT 'unknown';

ALTER TABLE companies -- It changes column name and type
CHANGE address company_address VARCHAR(100);

INSERT INTO companies (company_address, employee_count, employee_position)
VALUES ('Baker Street', 10 , 'Manager');

SELECT * FROM companies;


-- ALTER TABLE: Constraints

ALTER TABLE houses ADD CONSTRAINT positive_pprice CHECK (purchase_price >= 0); -- CONSTRAINT positive_pprice is optional (named constraint)

ALTER TABLE houses ADD CHECK (sale_price >= 0);

INSERT INTO houses(purchase_price, sale_price) -- Error Code: 3819. Check constraint 'positive_pprice' is violated.
VALUES (-4, 10);

INSERT INTO houses(purchase_price, sale_price) -- Error Code: 3819. Check constraint 'houses_chk_1' is violated.
VALUES (4, -10);

ALTER TABLE houses DROP CONSTRAINT positive_pprice; -- named constraint

ALTER TABLE houses DROP CONSTRAINT houses_chk_1; -- automatic constraint





