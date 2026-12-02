/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Department table Creation
Purpose      : Creates a table named department
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. FOREIGN KEY
Author       : Savyo Tom Mathew
Date         : 02-12-2026
--------------------------------------------------
*/


show databases;
use college_db;
CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);
show tables;
describe department;

