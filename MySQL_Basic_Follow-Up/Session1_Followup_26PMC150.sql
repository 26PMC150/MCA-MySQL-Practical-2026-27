use college_db;
/*Part A */
INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');

select * from department;

INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

select * from student;

INSERT INTO course (course_name, course_code, duration, fee, status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

select * from course;

/*Part B */

update student
set department_id = 2
where student_name = 'Sijo Thomas';

select * from student;

update course
set course_fee = course_fee * 1.10;

select * from course;

delete from student
where student_name = 'Amit Singh';

select * from student;


delete from department
where department_id = 3;

select * from department;
select * from student;

/*Part C */

alter table student
add column phone_number varchar(15);

describe student;

alter table student
modify column student_name varchar(100);

describe student;

alter table department
drop column building;

describe department;

/* Part D */

select * from student
where age > 20
and department_id = 1
or department_id = 2;

select * from student
where email like '%@gmail.com';

select * from student
order by admission_date desc;

select count(*) as total_students, avg(age) as average_age from student;

select department_id, count(*) as total_students from student
group by department_id;

select student.student_name, 
		student.email,
		department.department_name
from student
inner join department
on student.department_id = department.department_id;
