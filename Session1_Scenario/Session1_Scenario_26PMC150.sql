/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1 Scenario
Topic        : Database Creation
Purpose      : Database Design and Implementation from a Scenario
Author       : Savyo Tom Mathew
Date         : 05-12-2026
--------------------------------------------------
*/

#Step 1
-- Create the database
create database citycare_db;
use citycare_db;

#Step 2 & 3
create table department (
    department_id int auto_increment primary key,
    department_name varchar(100) not null unique,
    floor_number int not null
);

create table doctor (
    doctor_id int auto_increment primary key,
    registration_number varchar(50) not null unique,
    doctor_name varchar(100) not null,
    specialization varchar(100) not null,
    email varchar(100) not null unique,
    department_id int not null,
    
    foreign key (department_id)
    references department(department_id)
);

create table patient (
    patient_id int auto_increment primary key,
    patient_name varchar(100) not null,
    date_of_birth date not null,
    phone_number varchar(15) not null unique,
    blood_group varchar(3) not null,
    check (blood_group in
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

create table appointment (
    appointment_id int auto_increment primary key,
    appointment_date date not null,
    appointment_time time not null,
    doctor_id int not null,
    patient_id int not null,
    status varchar(20) not null default 'Scheduled',
    
    foreign key (doctor_id)
    references doctor(doctor_id),
    foreign key (patient_id)
    references patient(patient_id),
    check (status in ('Scheduled', 'Completed', 'Cancelled')) 
);

#Step 4
show tables;
describe department;
describe doctor;
describe patient;
describe appointment;

#Step 5
insert into department (department_name, floor_number)
values('Cardiology', 2),('Pediatrics', 3);

insert into doctor
(registration_number, doctor_name, specialization, email, department_id)
values ('REG101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@gmail.com', 1),
('REG102', 'Dr. Meera Nair', 'Pediatrician',
 'meera@gmail.com', 2);

insert into patient
(patient_name, date_of_birth, phone_number, blood_group)
values('Rahul Menon', '2000-05-15', '9876543210', 'A+'),
('Anjali Thomas', '1998-08-20', '9876543211', 'O+');

insert into appointment
(appointment_date, appointment_time, doctor_id, patient_id)
values('2026-12-10', '10:00:00', 1, 1),
('2026-12-11', '11:30:00', 2, 2); 

#Step 6
#1
insert into doctor
(registration_number, doctor_name, specialization, email, department_id)
values ('REG103', 'Dr. John Mathew', 'Surgeon','john@gmail.com', 999);
-- Reason of error: FOREIGN KEY constraint violation because Department ID 999 does not exist.

#2
insert into patient
(patient_name, date_of_birth, phone_number, blood_group)
values('Kevin Joseph', '2001-04-10', '9876543212', 'C+');
-- Reason of error: CHECK constraint violation because C+ is not an allowed blood group.

#3
insert into patient
(patient_name, date_of_birth, phone_number, blood_group)
values('David Thomas', '1999-06-12', '9999999999', 'B+');

insert into patient
(patient_name, date_of_birth, phone_number, blood_group)
values('Joseph Mathew', '2002-02-15', '9999999999', 'O-');
-- Reason of error: This should give an error because the phone number must be UNIQUE.

#4
insert into doctor
(registration_number, specialization, email, department_id)
values('REG104', 'Neurologist', 'neurologist@gmail.com', 1);
-- Reason of error: NOT NULL constraint violation beacuse doctor name cannot be empty or NULL.

