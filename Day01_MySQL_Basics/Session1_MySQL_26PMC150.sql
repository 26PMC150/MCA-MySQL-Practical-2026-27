/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Create library_db
Author       : Savyo Tom Mathew
Date         : 02-12-2026
--------------------------------------------------
*/

create database library_db;
use library_db;

create table book (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

create table member(
	member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

show tables;
describe book;
describe member;
