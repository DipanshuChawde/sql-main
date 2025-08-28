Session 4
------------------
CRUD Operations
----------------------

create - insert statements
read - select statements
update - update statements
delete - delete statements

drop table employee;

CREATE TABLE employee(
id int PRIMARY Key auto_incerment,
firstname varchar(20) NOT NULL,
middlename varchar(20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar(20) NOT NULL DEFAULT 'bangalore'
);

desc employee;

INSERT INTO employee(id, firstname, lastname, age, salary) VALUES(1, 'rajesh','sharma', 28, 10000);
INSERT INTO employee(firstname, lastname, age, salary) VALUES ('rajesh','sharma', 28, 10000);

INSERT INTO employee(firstname, lastname, age, salary) VALUES ('Maneesh','sharma', 28, 10000);

INSERT INTO employee(firstname, lastname, age, salary) VALUES ('kapil','sharma', 28, 10000);

INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (1, 'Rahul', NULL, 'Sharma', 30, 60000, 'Bangalore');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (2, 'Sneha', 'K.', 'Verma', 28, 55000, 'Mumbai');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (3, 'Amit', NULL, 'Patel', 35, 75000, 'Delhi');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (4, 'Neha', 'R.', 'Mishra', 42, 68000, 'Bangalore');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (5, 'Vikas', 'L.', 'Gupta', 29, 62000, 'Hyderabad');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (6, 'Divya', NULL, 'Nair', 27, 53000, 'Chennai');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (7, 'Rohit', 'A.', 'Kumar', 33, 70000, 'Pune');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (8, 'Priya', NULL, 'Singh', 41, 64000, 'Kolkata');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (9, 'Ankit', 'B.', 'Yadav', 34, 72000, 'Bangalore');
INSERT INTO employee (id, firstname, middlename, lastname, age, salary, location) VALUES (10, 'Meera', NULL, 'Desai', 26, 50000, 'Ahmedabad');




select command
--------

-- selecting all columns
select * from employee;

-- selecting specific columns
select firstname, lastname from employee;

-- select by applying a where clause (filter condition)
select * from employee where age > 29;

mysql> select * from employee3 where middlename = null;
Empty set (0.00 sec)

mysql> select * from employee3 where middlename = NULL;
Empty set (0.00 sec)

mysql> select * from employee3 where middlename = 'NULL';
Empty set (0.00 sec)

mysql> select * from employee3 where middlename is NULL;
+----+-----------+------------+----------+-----+--------+-----------+
| id | firstname | middlename | lastname | age | salary | location  |
+----+-----------+------------+----------+-----+--------+-----------+
|  1 | Rahul     | NULL       | Sharma   |  30 |  60000 | Bangalore |
|  3 | Amit      | NULL       | Patel    |  35 |  75000 | Delhi     |
|  6 | Divya     | NULL       | Nair     |  27 |  53000 | Chennai   |
|  8 | Priya     | NULL       | Singh    |  31 |  64000 | Kolkata   |
| 10 | Meera     | NULL       | Desai    |  26 |  50000 | Ahmedabad |
+----+-----------+------------+----------+-----+--------+-----------+
5 rows in set (0.00 sec)

mysql> select * from employee3 where middlename is null;
+----+-----------+------------+----------+-----+--------+-----------+
| id | firstname | middlename | lastname | age | salary | location  |
+----+-----------+------------+----------+-----+--------+-----------+
|  1 | Rahul     | NULL       | Sharma   |  30 |  60000 | Bangalore |
|  3 | Amit      | NULL       | Patel    |  35 |  75000 | Delhi     |
|  6 | Divya     | NULL       | Nair     |  27 |  53000 | Chennai   |
|  8 | Priya     | NULL       | Singh    |  31 |  64000 | Kolkata   |
| 10 | Meera     | NULL       | Desai    |  26 |  50000 | Ahmedabad |
+----+-----------+------------+----------+-----+--------+-----------+
5 rows in set (0.00 sec)

-- -------------case insensitive and sensitive--------------------------

select * from employee where firstname='maneesh';

by default it is case insensitive.----

select * from employee where binary firstname='maneesh';

the above statement will match the exact case and is case sensitive.--------


-- more ex---
mysql> insert into employee3 values (11, 'priya', 'hement', 'kale', 44, 75000, 'pune');
Query OK, 1 row affected (0.01 sec)

mysql> select * from employee3 where firstname = 'priya';
+----+-----------+------------+----------+-----+--------+----------+
| id | firstname | middlename | lastname | age | salary | location |
+----+-----------+------------+----------+-----+--------+----------+
|  8 | Priya     | NULL       | Singh    |  31 |  64000 | Kolkata  |
| 11 | priya     | hement     | kale     |  44 |  75000 | pune     |
+----+-----------+------------+----------+-----+--------+----------+
2 rows in set (0.00 sec)

mysql> select * from employee3 where binary firstname = 'priya';
+----+-----------+------------+----------+-----+--------+----------+
| id | firstname | middlename | lastname | age | salary | location |
+----+-----------+------------+----------+-----+--------+----------+
| 11 | priya     | hement     | kale     |  44 |  75000 | pune     |
+----+-----------+------------+----------+-----+--------+----------+
1 row in set, 1 warning (0.01 sec)

mysql> select * from employee3 where binary firstname = 'Priya';
+----+-----------+------------+----------+-----+--------+----------+
| id | firstname | middlename | lastname | age | salary | location |
+----+-----------+------------+----------+-----+--------+----------+
|  8 | Priya     | NULL       | Singh    |  31 |  64000 | Kolkata  |
+----+-----------+------------+----------+-----+--------+----------+
1 row in set, 1 warning (0.00 sec)


-- Alias
select firstname as name, lastname as surname from employee;
select firstname as name , lastname as surname from employee3 where age > 40;
select firstname as name , lastname as surname from employee3 where age > 30;
select firstname as name , lastname as surname , age from employee3 where age > 30;

Upadate command
----------------
update employee3 set middlename = 'naresh' WHERE firstname = 'priya' and lastname = 'singh';
update employee3 set middlename = 'Himesh' WHERE id = 6;

SET SQL_SAFE_UPDATES = 0;
update employee3 set middlename = 'suresh' WHERE firstname = 'priya' and lastname = 'singh';
SET SQL_SAFE_UPDATES = 1;

-- In MySQL Workbench, safe update mode isn't just about having a WHERE clause — 
-- the clause must reference a key column (like a PRIMARY KEY or UNIQUE INDEX). 
-- firstname and lastname are not key columns, so even with a WHERE clause, 
-- Workbench considers this risky.


update employee set location='hyderabad' where firstname='kapil';
select * from employee;
update employee set location='hyderabad';
update employee set salary= salary+5000;
update employee set location='bangalore' where firstname='maneesh' and lastname = 'sinha';

delete command
-----------

delete from employee where id=3;
select * from employee;
delete from employee; //delete all records 

update deals with data manupulations and alter deals with structure manupulations
----------------------------------------------------------------------------------

Alter command
-----------------

Alter is to alter the structure of the table.

alter table employee add column jobtitle varchar(50);

alter table employee drop column jobtitle;

alter table employee modify column firstname varchar(30);

alter table employee drop primary key;

alter table employee add primary.key(id);

alter table employee add column jobtitle varchar(20) not null default 'manager'; 
alter table employee add column workmode varchar(20) not null default 'office'; 
alter table employee drop column jobtitle;
select * from employee;


alter table employee add column jobtitle varchar(20) not null default 'manager'; 
alter table employee add column workmode varchar(20) not null default 'office'; 
alter table employee drop column jobtitle;
select * from employee;
DDL VS DML
-----------------------------

Data Definition Language - deals with table structure

Create, Alter, Drop - DDL commands

Data Manipulation Language - here we deal with the data directly.

insert, update, delete - DML commands

delete from employee; -- DML 
delete delets records one by one ---slow

Truncate also removes all records - DDL

truncate internally drops the table and recreates it.--- fast

column rename
alter table student rename age to std_age int;

