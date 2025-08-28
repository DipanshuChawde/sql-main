-- ----------day1.basic--------------------------------------------------------
(for command prompt mysql -u root -p amd password root)
Session 1
------------

what is a database - a collection of data and holds this
data in the form of tables

what is a table - holds the data in form of rows and
columns.

It is similar to excel spreadsheet

The database provides us the capability to access and
manipulate this data.

2 types of database
---------------------
1. Relational Database - rows & columns and also the
tables have relation between them.

MySQL
SQL server
PostreSQL
SQLite
MariaDB

2. NOSQL Database - Key value, Document, Graph

Hbase
mongodb
cassandra

SQL - Structured Query Language and is used to query a relational DB

mysql vs SQL
mysql is relational database which holds the data a
nd sql is way to communicate with mysql with what ever operation we want to do

for relational db language is same with slite difference thay you do not worry about It
where nosql each having its different quering language
Installation 
---------------

groomIDE

mysql-ctl cli;

or 
--
mysql -u root -p 
password root


my first database
-------------------

show databases;

create database mydata;
show databases;
drop database mydata;
use mydata;    -- to go in any database
select database(); -- to know in which database i am now 

-- ---------day2.curd---------------------------------------------------------
create database mypract;
use mypract;
show tables;

-- CURD operations
-- create insert statements
-- update update statements
-- delete delete statements
-- retrive select statements
-- varchar  
create table employee (firstname varchar(20), middlename varchar(20), lastname varchar(20), age int , salary int, location varchar(20));
describe employee;

drop table employee;
-- retrive all records;
select * from employee;
-- insert operations 
insert into employee(firstname, middlename, lastname, age , salary, location) values ('dipanshu', 'nitin', 'chawde', 30, 100000, 'pune');
insert into employee(firstname, middlename, lastname, age , salary, location) values ('neel', 'nitin', 'chawde', 10, 460000, 'pune'),
('tanish', 'nitin', 'chawde', 70, 400000, 'pune');

insert into employee values('satsh', 'kumar', 'sharma', 28, 20000, 'banglore');

insert into employee values('santosh', 'abhijeet', 'warma', 50, 6000000, 'banglore');
insert into employee values('rajesh', 'mohan', 'singh', 28, 20000, 'banglore'),('ajay', 'kumar', 'rathod', 40, 20000, 'banglore'),
('santosh', 'abhijeet', 'warma', 50, 6000000, 'banglore');
insert into employee(firstname, lastname, age , salary, location) values ('dipanshu', 'nitin', 'chawde', 30, 100000, 'pune');

insert into employee(firstname, lastname, age , salary, location) values ('dipanshu',  'chawde', 30, 100000, 'pune');
select * from employee;
insert into employee(lastname, age , salary, location) values ('chawde', 30, 100000, 'pune');
insert into employee(age , salary, location) values (30, 100000, 'pune');
insert into employee values('satsh', 'kumar', 'sharma', 28, -20000, 'banglore');
insert into employee values('satsh', 'kumar', 'sharma', -28, 20000, 'banglore');

 -- int by default signed 
 -- by  default if no value is given to any column value it takes as null

drop table employee;
show tables;
describe employee;
select database();

create table employee(
firstname varchar(20) not null,
middlename varchar(20),
lastname varchar(20) not null,
age int unsigned not null,
salary int unsigned not null,
location varchar(20) not null
);

insert into employee(firstname, middlename, lastname, age , salary, location) values ('dipanshu', 'nitin', 'chawde', 30, 100000, 'pune');
insert into employee(firstname, middlename, lastname, age , salary, location) values ('neel', 'nitin', 'chawde', 10, 460000, 'pune'),
('tanish', 'nitin', 'chawde', 70, 400000, 'pune');

insert into employee(lastname, age , salary, location) values ('chawde', 30, 100000, 'pune');

insert into employee(age , salary, location) values (30, 100000, 'pune');
insert into employee values('rajesh', 'mohan', 'singh', 28, 20000, 'banglore'),('ajay', 'kumar', 'rathod', 40, 20000, 'banglore'),
('santosh', 'abhijeet', 'warma', 50, 6000000, 'banglore');
select * from employee;

-- insert records in table
-- int datatype 
-- null constraint

-- ------day3.primary key----------------------------------------------------------------------------------

use mypract;
show tables;
describe employee1;
select * from employee1;
insert into employee1 values('meena', 'ravi','kale', 45,680000,null) ;
drop table employee1;

create table employee1(
firstname varchar(20) not null,
middlename varchar(20),
lastname varchar(20) not null,
age int unsigned, 
salary int unsigned,
location varchar(20) default 'pune'
);

insert into employee1(firstname, middlename, lastname, age, salary) values('dipanshu', 'nitin', 'chawde', 35, 100000);
insert into employee1(firstname, middlename, lastname, age, salary,location) values('dipanshu', 'nitin', 'chawde', 35, 100000,'delhi');

drop table employee1;

create table employee1(
firstname varchar(20) not null,
middlename varchar(20),
lastname varchar(20) not null,
age int unsigned, 
salary int unsigned,
location varchar(20) not null default 'pune'
);

describe employee1;
select * from employee1;

-- primary key constraints

drop table employee;

create table employee(
id int primary key,
firstname varchar(20) not null,
middlename varchar(20),
lastname varchar(20) not null,
age int unsigned, 
salary int unsigned,
location varchar(20) not null default 'pune'
);

describe employee;
select * from employee;
insert into employee(id,firstname, middlename, lastname, age, salary,location) values(1,'dipanshu', 'nitin', 'chawde', 35, 100000,'delhi');
select count(*) from employee;
insert into employee(firstname, middlename, lastname, age, salary,location) values('dipanshu', 'nitin', 'chawde', 35, 100000,'delhi');
insert into employee(id,firstname, middlename, lastname, age, salary,location) values(null,'dipanshu', 'nitin', 'chawde', 35, 100000,'delhi');
-- primary key 
-- 	can not be null
--     should be unique
--     used to identify each record uniquely 
--     you can have only one primary key

-- scenario 
-- 	dint want id column want to make existing colume as primary key
    
-- --------day4.primary key composit key unique key autoincrement and datatypes---------------------------

drop table employee;
create table employee(
id int primary key auto_increment,
firstname varchar(20) not null,
lastname varchar(20) not null,
age int unsigned, 
location varchar(20) not null default 'pune'
);
insert into employee(firstname, lastname, age,location) values('dipanshu', 'chawde', 35,'delhi');
insert into employee(id,firstname, lastname, age,location) values(3,'neel', 'chawde', 35,'delhi');
insert into employee(firstname, lastname, age,location) values('tanish', 'chawde', 35,'delhi');
select * from employee;

create table employee_demo(
id int primary key auto_increment,
firstname varchar(20) not null,
lastname varchar(20) not null,
age int unsigned, 
location varchar(20) not null default 'pune'
)auto_increment=100;


drop table employee_demo;
describe employee_demo;
insert into employee_demo(firstname, lastname, age,location) values('tanish', 'chawde', 35,'delhi');
select * from employee_demo;

-- ---------------------

create table student(
coursename varchar(20) not null,
rollno int unsigned not null, 
firstname varchar(20) not null,
lastname varchar(20) not null,
age int unsigned,  
location varchar(20) not null default 'pune',
primary key(coursename,rollno)
);
insert into student(coursename,rollno,firstname,lastname, age,location) values('cs',001, 'nitin', 'chawde', 35,'delhi');
select * from student;
insert into student(coursename,rollno,firstname,lastname, age,location) values('cs',001, 'nitin', 'chawde', 35,'delhi');

-- ----------data types numeric------------------------------------
MySQL Numeric Data Types - Detailed Examples
This document contains detailed information and examples for MySQL numeric data types, including positive and negative value inserts and 
memory allocation details.
TINYINT
Storage: 1 byte (Fixed)
Range: Signed: -128 to 127 | Unsigned: 0 to 255
Example SQL:
-- TINYINT Example
CREATE TABLE tinyint_demo (
    value TINYINT
);

-- Insert positive and negative values
INSERT INTO tinyint_demo (value) VALUES (100), (-100);
SMALLINT
Storage: 2 bytes (Fixed)
Range: Signed: -32,768 to 32,767 | Unsigned: 0 to 65,535
Example SQL:
-- SMALLINT Example
CREATE TABLE smallint_demo (
    value SMALLINT
);

-- Insert positive and negative values
INSERT INTO smallint_demo (value) VALUES (30000), (-30000);
MEDIUMINT
Storage: 3 bytes (Fixed)
Range: Signed: -8,388,608 to 8,388,607 | Unsigned: 0 to 16,777,215
Example SQL:
-- MEDIUMINT Example
CREATE TABLE mediumint_demo (
    value MEDIUMINT
);

-- Insert positive and negative values
INSERT INTO mediumint_demo (value) VALUES (8000000), (-8000000);
INT
Storage: 4 bytes (Fixed)
Range: Signed: -2,147,483,648 to 2,147,483,647 | Unsigned: 0 to 4,294,967,295
Example SQL:
-- INT Example
CREATE TABLE int_demo (
    value INT
);

-- Insert positive and negative values
INSERT INTO int_demo (value) VALUES (2000000000), (-2000000000);
BIGINT
Storage: 8 bytes (Fixed)
Range: Signed: ±9,223,372,036,854,775,807 | Unsigned: 0 to 18,446,744,073,709,551,615
Example SQL:
-- BIGINT Example
CREATE TABLE bigint_demo (
    value BIGINT
);

-- Insert positive and negative values
INSERT INTO bigint_demo (value) VALUES (9000000000000000000), (-9000000000000000000);
DECIMAL(10,2)
Storage: Variable (Depends on precision and scale)
Range: Exact numeric, e.g., up to 99999999.99 with DECIMAL(10,2)
Example SQL:
-- DECIMAL Example
CREATE TABLE decimal_demo (
    value DECIMAL(10,2)
);



-- -------------example-----------------------------
1. Numeric Data Types
Used for storing numbers (both integers and floating-point numbers).

a. Integer Types
TINYINT      	1            	-128 to 127                            	0 to 255
SMALLINT     	2            	-32,768 to 32,767                      	0 to 65,535
MEDIUMINT    	3            	-8,388,608 to 8,388,607               	0 to 16,777,215
INT / INTEGER	4            	-2,147,483,648 to 2,147,483,647       	0 to 4,294,967,295
BIGINT       	8            	-9,223,372,036,854,775,808 to           0 to 18,446,744,073,709,551,615
                                 9,223,372,036,854,775,807	

use mypract;
create table signednumeric(
    tiny_v tinyint,
    small_v smallint,
    med_v mediumint,
    int_v int,
    bigint_v bigint   
);

describe signednumeric;


select * from signednumeric;
insert into signednumeric values(-128, -32768,-8388608,-2147483648,-9223372036854775807);
insert into signednumeric values(127, 32767 ,8388607,2147483647,9223372036854775807);
-- out of range 
insert into signednumeric values(127, 32768 ,8388607,2147483647,9223372036854775807);
insert into signednumeric values(-128, -32768,-8388608,-2147483648,-9223372036854775809);

create table unsignednumeric(
    tiny_v tinyint unsigned,
    small_v smallint unsigned,
    med_v mediumint unsigned,
    int_v int unsigned,
    bigint_v bigint unsigned  
);
describe unsignednumeric;

insert into unsignednumeric values(255, 65535,16777215,4294967295,18446744073709551615);
insert into unsignednumeric values(0,0,0,0,0);
-- wrong 
insert into unsignednumeric values(12, 3276,838860,21474836,922337203685477);