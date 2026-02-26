-- One To Many & Joins

-- Working With FOREIGN KEY

-- Every customers can have many orders, but each order belongs to one customer.
CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE orders(
	id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE,
    amount DECIMAL(8,2),
    customer_id INT,
	FOREIGN KEY(customer_id) REFERENCES customers(id) -- It doesn't have to be unique but it does have to reference a real ID in the other table.
);

INSERT INTO customers (first_name, last_name, email) 
VALUES ('Boy', 'George', 'george@gmail.com'),
       ('George', 'Michael', 'gm@gmail.com'),
       ('David', 'Bowie', 'david@gmail.com'),
       ('Blue', 'Steele', 'blue@gmail.com'),
       ('Bette', 'Davis', 'bette@aol.com');
       
       
INSERT INTO orders (order_date, amount, customer_id)
VALUES ('2016-02-10', 99.99, 1),
       ('2017-11-11', 35.50, 1),
       ('2014-12-12', 800.67, 2),
       ('2015-01-03', 12.50, 2),
       ('1999-04-11', 450.25, 5);
       
INSERT INTO orders (order_date, amount, customer_id) 
VALUES ('2022-02-14', 70.99, 999);
-- Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails (`pet_shop`.`orders`, CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`))
-- 999 doesn't exist on customers table.


INSERT INTO orders (order_date, amount, customer_id)
VALUES ('2025-01-06', 43.25, 3);

-- Also note: orders table id skips the number 6 because the failed insert (with customer_id = 999)
-- still incremented the AUTO_INCREMENT counter even though it didn’t insert a row.
SELECT * FROM orders;


-- Cross Joins

-- Find the id of the customer whose last name is 'George'
SELECT id FROM customers WHERE last_name = 'George';

-- Find all orders that belong to customer with id = 1
SELECT * FROM orders WHERE customer_id = 1;

-- Same as above, but using a subquery to find 'George's id dynamically
SELECT * FROM orders 
WHERE customer_id = (SELECT id FROM customers WHERE last_name = 'George');
-- These are good technic but we are still not seeing any information from the customers table alongside the information from the orders table.
-- It would be nice to have that information joined together.

-- To perform a (kind of useless) cross join:
-- This returns every possible combination of customers × orders
-- (Cartesian product) — meaning each customer is paired with every order.
-- Cross joins are mainly used when we need ALL possible combinations
-- between two tables (for example, generating all city–month pairs, 
-- or creating test data). In most real cases, it's rarely used.
SELECT * FROM customers, orders;


-- Inner Joins

-- Select all records from A and B where the join condition is met

SELECT * FROM customers
JOIN orders ON orders.customer_id = customers.id;

SELECT first_name, last_name, order_date, amount FROM customers
INNER JOIN orders ON orders.customer_id = customers.id; -- Default JOIN is INNER JOIN: you don't need to write INNER explicitly.

-- For INNER JOIN, table order does NOT affect the result.
-- Only the ON condition matters. Column order in output may differ,
-- but the matched rows are always the same.
-- Also, for INNER JOIN, the order of columns in the ON condition does NOT matter.
SELECT * FROM orders
JOIN customers ON customers.id = orders.customer_id;


-- "Arbitrary" means random or without a real key rule.
-- It’s a join without a natural (primary–foreign key) relationship.
-- Here, customers.id and orders.id are unrelated columns,
-- so this is called an arbitrary join.
SELECT * FROM orders
JOIN customers ON customers.id = orders.id;


-- Inner Joins With Group By

SELECT first_name, last_name, SUM(amount) AS total
FROM customers
JOIN orders ON customers.id = orders.customer_id
GROUP BY first_name, last_name
ORDER BY total;

-- Left Join

-- Select everything FROM A, along with any matching records in B

-- For LEFT JOIN, the order of columns in the ON condition does NOT matter.
-- What matters is that the columns correctly match the intended relationship.
-- HOWEVER, the order of tables DOES matter:
-- The left table (before LEFT JOIN) will return all its rows,
-- while the right table (after LEFT JOIN) only returns matching rows (NULL if no match).

SELECT first_name, last_name, order_date, amount
FROM customers -- This table is left
LEFT JOIN orders ON orders.customer_id = customers.id;

SELECT order_date, amount, first_name, last_name
FROM orders -- This table is left
LEFT JOIN customers ON orders.customer_id = customers.id;


-- Left Join With Group By

SELECT first_name, last_name, SUM(amount) as money_spent FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY first_name,last_name;

-- IFNULL(expr1, expr2) returns expr2 when expr1 is NULL.
SELECT first_name, last_name, IFNULL(SUM(amount), 0) as money_spent FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY first_name,last_name;

-- Right Join

-- Selects everything FROM B, along with any matching records in A 


-- For RIGHT JOIN, the order of columns in the ON condition does NOT matter.
-- What matters is that the columns correctly match the intended relationship.
-- HOWEVER, the order of tables DOES matter:
-- The right table (after RIGHT JOIN) will return all its rows,
-- while the left table (before RIGHT JOIN) only returns matching rows (NULL if no match).


-- Added this row to show the difference.  
-- Normally, an order without customer_id is not allowed (foreign key constraint).
INSERT INTO orders (amount, order_date) 
VALUES(99, CURDATE());

SELECT first_name, last_name, order_date, amount
FROM customers -- This is left
RIGHT JOIN orders ON customers.id = orders.customer_id; -- This is right

-- NOTE: In every JOIN type, the first table is the LEFT table, and the second is the RIGHT table.



-- On Delete Cascade

-- ON DELETE CASCADE is a foreign key option.
-- It means that when a referenced row in the parent table is deleted,
-- all related rows in the child table are automatically deleted.
-- Example: if a customer is deleted, all their orders are also deleted.

CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE orders(
	id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE,
    amount DECIMAL(8,2),
    customer_id INT,
	FOREIGN KEY(customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

DELETE FROM customers WHERE last_name = 'George';

SELECT * FROM customers;

SELECT * FROM orders;



-- Joins Exercise

CREATE TABLE students(
	id INT auto_increment PRIMARY KEY,
    first_name VARCHAR(100)
);

CREATE TABLE papers(
	title VARCHAR(100),
    grade DECIMAL(4,2),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES  students(id)
);

INSERT INTO students (first_name) VALUES 
('Caleb'), ('Samantha'), ('Raj'), ('Carlos'), ('Lisa');
 
INSERT INTO papers (student_id, title, grade ) VALUES
(1, 'My First Book Report', 60),
(1, 'My Second Book Report', 75),
(2, 'Russian Lit Through The Ages', 94),
(2, 'De Montaigne and The Art of The Essay', 98),
(4, 'Borges and Magical Realism', 89);

SELECT first_name, title, grade FROM students
JOIN papers ON students.id = papers.student_id
ORDER BY grade DESC;

SELECT first_name, title, grade FROM students
LEFT JOIN papers ON students.id = papers.student_id;

SELECT first_name, IFNULL(title,'MISSING'), IFNULL(grade, 0) FROM studentS
LEFT JOIN papers ON students.id = papers.student_id;

SELECT first_name, IFNULL(AVG(grade),0) as average FROM students
LEFT JOIN papers ON students.id = papers.student_id
GROUP BY first_name
ORDER BY average DESC;

SELECT first_name, IFNULL(AVG(grade),0) as average,
CASE 
	WHEN IFNULL(AVG(grade),0) >= 75 THEN 'PASSING'
	ELSE 'FAILING'
	END AS passing_status
FROM students
LEFT JOIN papers ON students.id = papers.student_id
GROUP BY first_name
ORDER BY average DESC;

