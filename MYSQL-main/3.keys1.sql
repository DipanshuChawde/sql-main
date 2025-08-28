Session 3
--------------

Primary Key

Auto Increment Keys

Unique Key

Primary Key vs Unique Key

use mydata;
INSERT INTO employee(firstname, lastname, age, salary) VALUES ('rajesh', 'sharma', 28, 10000);
INSERT INTO employee(firstname, lastname, age, salary) VALUES ('rajesh', 'sharma', 28, 10000);

select * from employee;

How to odentify rajesh Uniquely-------

primary key
---------------------
I
uniquely identify each record in the table

drop table employee;

CREATE TABLE employee (
id int PRIMARY Key,
firstname varchar(20) NOT NULL,
middlename varchar(20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar(20) NOT NULL DEFAULT 'bangalore'
);

desc employee;

INSERT INTO employee(id, firstname, lastname, age, salary) VALUES (1, 'rajesh','sharma', 28, 10000);

second time gives error---------
INSERT INTO employee(id, firstname, lastname, age, salary) VALUES (1, 'rajesh','sharma', 28, 10000);

for a primary key NULL is not allowed and also repeated values are not allowed-----------

INSERT INTO employee(id, firstname, lastname, age, salary) VALUES (NULL, 'rajesh', 'sharma', 28, 10000); //error


other way to define primary key------

CREATE TABLE employee (
id int AUTO_INCREMENT,
firstname varchar(20) NOT NULL,
middlename varchar (20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar (20) NOT NULL DEFAULT 'bangalore',
PRIMARY KEY(id)
);



INSERT INTO employee(firstname, lastname, age, salary) VALUES ('rajesh','sharma', 28, 10000);

select * from employee;

INSERT INTO employee(firstname, lastname, age, salary) VALUES ('kapil','sharma', 28, 10000);

select * from employee;

unique key
--------------

you can have only one primary key

and the primary key cannot hold any NULL

we should use primary key when we have to uniquely identify each record.

unique key can hold NULL

for example in MySQL a unique key can hold any number of NULL
values

in some of the other famous DBs unique key hold only one NULL

so the purpose of unique key is to make sure the values do not
duplicate

we can have only one primary key but multiple unique keys in a
table.

employee table suppose emp id is primary key and emp emailid can be unique key

composit primary key
---------------------

drop table employee;

CREATE TABLE employee (
firstname varchar(20) NOT NULL,
lastname varchar(20) NOT NULL,
age int NOT NULL,
primary key(firstname, lastname)
);

insert into employee values('kapil', 'sharma',28)

insert into employee values('kapil', 'varma',28)

insert into employee values('kapil', 'sharma',28) //error

insert into employee values('kapil', NULL,28) //error primary key will not allow null

Unique key
--------------
drop table employee;

CREATE TABLE employee (
id int UNIQUE KEY,
firstname varchar(20),
lastname varchar(20),
age int NOT NULL
);

insert into employee values(1, 'kapil', 'sharma', 20);

insert into employee values(1, 'kapil', 'sharma', 20);
ERROR 1062 (23000): Duplicate entry '1' for key 'id'

insert into employee values(null, 'kapil', 'sharma', 20);
Query OK, 1 row affected (0.08 sec)

mysql> insert into employee values(null, 'kapil', 'sharma', 20);
Query OK, 1 row affected (0.02 sec)

more than one null value allwed -------------
CREATE TABLE employee (
id int,
firstname varchar(20),
lastname varchar(20),
age int NOT NULL,
UNIQUE KEY(id, firstname)
); //for explanation only

