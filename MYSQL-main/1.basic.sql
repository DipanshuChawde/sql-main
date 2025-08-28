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

create table
------------------

int for numeric value
varchar for string


create table employee (
    empname varchar(20),
    age int,
    salary int
);

show tables;
describe tablename;


droping database and table
---------------------------

drop table tablename;
drop database databasename; --run select database(); --gives null

if no database selected then create table
create table mydata.employee (
    empname varchar(20),
    age int,
    salary int
);

drop table employee;


CREATE TABLE employee (
firstname varchar(20),
middlename varchar(20),
lastname varchar(20),
age int,
salary int,
location varchar(20)
);

desc employee;












