-- Database Triggers
-- A database trigger is an automatically executed piece of code that runs when an INSERT, UPDATE, or DELETE event occurs on a table
-- Syntax:
-- CREATE TRIGGER trigger_name {BEFORE | AFTER} {INSERT | UPDATE | DELETE} ON table_name FOR EACH ROW BEGIN ... END;

CREATE DATABASE trigger_demo;
USE trigger_demo;

CREATE TABLE users(
	username VARCHAR(100),
    age INT
);

INSERT INTO users(username, age) VALUES('bobby', 23);
INSERT INTO users(username, age) VALUES('Sally', 16);

SELECT * FROM users;

-- EXAMPLE 1: A simple Validation

DELIMITER $$  -- Changes the statement delimiter so MySQL can parse the trigger body

CREATE TRIGGER must_be_adult
BEFORE INSERT ON users   -- Trigger runs before inserting a row into users table
FOR EACH ROW             -- Executes once for every inserted row
BEGIN
    IF NEW.age < 18 THEN -- NEW refers to the new row values being inserted
        SIGNAL SQLSTATE '45000'  -- SQLSTATE = error code, 45000 = user-defined (custom) error
        SET MESSAGE_TEXT = 'Must be an adult!'; -- Custom error message
    END IF;
END;
$$

DELIMITER;  -- Resets delimiter back to default

SHOW TRIGGERS;

INSERT INTO users(username, age) VALUES('Sue', 45);
INSERT INTO users(username, age) VALUES('Yang', 14); -- Error Code: 1644. Must be an adult!

SELECT * FROM users;


-- EXAMPLE 2: Preventing Self-Follows
USE ig_clone;

INSERT INTO follows(follower_id, followee_id) VALUES(4,4);

DELIMITER $$

CREATE TRIGGER prevent_self_follows
BEFORE INSERT ON follows
FOR EACH ROW
BEGIN
    IF NEW.follower_id = NEW.followee_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'You cannot follow yourself';
    END IF;
END;
$$

DELIMITER ;

INSERT INTO follows(follower_id, followee_id) VALUES(7,2);
INSERT INTO follows(follower_id, followee_id) VALUES(5,5); -- Error Code: 1644. You cannot follow yourself


-- EXAMPLE 3: Logging Unfollows

CREATE TABLE unfollows (
	follower_id INTEGER NOT NULL,
    followee_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY(follower_id) REFERENCES users(id),
    FOREIGN KEY(followee_id) REFERENCES users(id),
    PRIMARY KEY(follower_id,followee_id)
);


DELIMITER $$

CREATE TRIGGER capture_unfollow
AFTER DELETE ON follows
FOR EACH ROW
BEGIN
	-- Default way of inserting:
	-- INSERT INTO unfollows(follower_id, followee_id) VALUES(OLD.follower_id, OLD.followee_id);
    INSERT INTO unfollows
    SET
    follower_id = OLD.follower_id,
    followee_id = OLD.followee_id;
END;
$$

DELIMITER ;

SELECT * FROM follows LIMIT 5;

DELETE FROM follows WHERE follower_id = 2 AND followee_id = 1;
DELETE FROM follows WHERE follower_id = 3;

SELECT * FROM unfollows;



-- Managing Triggers

-- Listing Triggers
SHOW TRIGGERS;

-- Remove Triggers
DROP TRIGGER prevent_self_follows;