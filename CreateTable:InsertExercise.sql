

-- Define an Employees table, with the following fields:

CREATE TABLE Employees(
id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
middle_name VARCHAR(50) ,
last_name VARCHAR(50),
age INT NOT NULL,
current_status VARCHAR(50) NOT NULL DEFAULT  'employed'
);

-- Another way of defining the primary key:
CREATE TABLE Employees (
    id INT AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    current_status VARCHAR(50) NOT NULL DEFAULT 'employed',
    PRIMARY KEY(id)
);

DESC Employees;
/*

# Field, Type, Null, Key, Default, Extra
'id', 'int', 'NO', 'PRI', NULL, 'auto_increment'
'first_name', 'varchar(50)', 'NO', '', NULL, ''
'last_name', 'varchar(50)', 'NO', '', NULL, ''
'middle_name', 'varchar(50)', 'YES', '', NULL, ''
'age', 'int', 'NO', '', NULL, ''
'current_status', 'varchar(50)', 'NO', '', 'employed', ''

*/


INSERT INTO Employees (first_name, last_name, age)
VALUES('Thomas', 'Chickenman', 78);

INSERT INTO Employees (first_name, last_name, middle_name, age, current_status)
VALUES('Emma', 'Harry', 'Watson', 50, 'manager');


SELECT * FROM Employees;

/*

# id, first_name, last_name, middle_name, age, current_status
'1', 'Thomas', 'Chickenman', NULL, '78', 'employed'
'2', 'Emma', 'Harry', 'Watson', '50', 'manager'

*/

