-- CODE: Creating Tables

CREATE DATABASE pet_shop;

USE pet_shop;

SELECT DATABASE();

-- Creating Tables:

CREATE TABLE cats(
	name VARCHAR(50),
    age INT
);

CREATE TABLE dogs(
	name VARCHAR(50),
    breed VARCHAR(50),
    age INT
);