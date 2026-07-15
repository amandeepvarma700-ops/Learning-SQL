CREATE DATABASE COLLEGE;

USE COLLEGE;


CREATE TABLE STUDENT(
ID INT PRIMARY KEY,
NAME VARCHAR(50),
AGE INT
);

INSERT INTO STUDENT
(ID, NAME, AGE)
VALUES
(101,"RAJU SIR",19),
(102,"MONU SIR",20),
(103,"BITTU SIR",21),
(104,"AMAN SIR",22),
(105,"SOME SIR", 23),
(106,"ANEESHA MAM",24),
(107,"ADITI MAM",20);

SELECT * FROM STUDENT;

-- truncate - TO DELETE TABLE'S DATA - ITS different it just deletes the data of table
TRUNCATE TABLE STUDENT;


# practice qns 
/*Change the name of the column to "full name", 
delete all the students who scored marks less than 80, 
and delete the column for grades.  
*/

CREATE TABLE STUDENT(
ROLLNO INT PRIMARY KEY,
NAME VARCHAR(50),
MARKS INT NOT NULL,
GRADE VARCHAR(50),
CITY VARCHAR(50)
);

INSERT INTO STUDENT
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "A", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

ALTER TABLE STUDENT
CHANGE COLUMN NAME FULL_NAME VARCHAR(50);

DELETE FROM STUDENT 
WHERE MARKS<80;

ALTER TABLE STUDENT
DROP COLUMN GRADE;

SELECT * FROM STUDENT;
