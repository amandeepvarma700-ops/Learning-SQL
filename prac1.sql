CREATE DATABASE XYZ;

-- creating a table inside the DB to store employee info (id, name and salary)
USE XYZ;

CREATE TABLE info(
-- format --> name type constraint
id int PRIMARY KEY,
name varchar(50),
salary int
);


# Adding values to database

INSERT INTO info values(1,"adam",25000);
INSERT INTO info values(2,"bob",30000);
INSERT INTO info values(3,"casey",40000);

SELECT * FROM info;

SHOW TABLES;