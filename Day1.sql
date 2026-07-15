CREATE DATABASE college;
CREATE DATABASE  IF NOT EXISTS college;
-- create database school; 

#drop database school;

Use college;

-- CREATE TABLE Student(
-- 	id INT PRIMARY KEY,
--     name VARCHAR(50),
--     age INT NOT NULL
-- );


-- INSERT INTO Student Values(1,"Aman",26);
-- INSERT INTO Student Values(2,"DEEP",24);

-- DROP TABLE Student; 

CREATE TABLE Student(
ROLLNO INT PRIMARY KEY,
NAME VARCHAR(50)
);

SELECT * FROM Student;

INSERT INTO Student
(rollno,name)
Values
(101,"Raja"),
(102,"Babu"),
(103,"Ram");

-- in single line
INSERT INTO Student VALUES(104,"Laxman")


