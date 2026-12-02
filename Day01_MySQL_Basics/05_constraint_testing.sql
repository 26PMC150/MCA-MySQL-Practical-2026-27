/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Contraints testing 
Author       : Savyo Tom Mathew
Date         : 02-12-2026
--------------------------------------------------
*/
use college_db;
insert into department
(department_name, building)
values
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

select * from department;

insert into student
(student_name, email, age, admission_date, department_id)
values
('Sijo Thomas', 'sijothomas@gmail.com', 21, '2026-06-21', 1);

select * from student;