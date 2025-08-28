Learn SQL the Right Way - Session 2
----------------------------------------

CRUD Operations
----------------------

create - insert statements
read - select statements
update - update statements
delete - delete statements

Creation of table and Insert statements
-------------------------------------------

emp loyee table

you prefer to hire from bangalore

CREATE TABLE employee (
firstname varchar(20),
middlename varchar(20),
lastname varchar(20),
age int,
salary int,
location varchar(20)
)


INSERT INTO employee(firstname, middlename, lastname, age,
salary, location) VALUES ('kapil', 'kumar', 'sharma', 28,
10000, 'bangalore');

INSERT INTO employee . VALUES('satish','kumar','sharma', 28,1000, 'pune');


INSERT INTO employee(firstname, lastname, age, salary,
location) VALUES ("rajes'h", 'sharma', 32, 20000, 'bangalore') ;

INSERT INTO employee(firstname, lastname, age, salary,
location) VALUES ('rajes\'h', 'sharma', 32, 20000,'bangalore') ;

INSERT INTO employee(firstname, middlename, lastname, age,
salary, location) VALUES ('kapil', 'kumar','sharma', 28,
10000, 'bangalore'), ('satish', 'kumar','sinha', 30, 20000,'bangalore' ) ;

wrong query
---------------

INSERT INTO employee(firstname, middlename, lastname, age,
salary, location) VALUES ('kapilksdkshdkssjdljndalksd', 'kumar','sharma', 28,
10000, 'bangalore'), ('satish', 'kumar','sinha', 30, 20000,'bangalore' ) ;

INSERT INTO employee(firstname, middlename, lastname, age,
salary, location) VALUES ('kapil', 'kumar','sharma', 28,
10000, 'bangalore'), ('satish', 'kumar','sinha', 'thirty, 20000,'bangalore' ) ;
-----------------------

null for first name
INSERT INTO employee(middlename, lastname, age, salary, location) VALUES ('kumar','sharma', 20, 10000, 'bangalore');


NULL constaints
-----------
something that is unkonwn middle or last name can be null but not first 
so first name or many columns can not  be null

drop table employee;

NOT NULL constaint
--------------------

CREATE TABLE employee (
firstname varchar(20) NOT NULL,
middlename varchar(20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar(20) NOT NULL
);

desc employee;

this wont work
----------------
INSERT INTO employee(middlename, lastname, age, salary, location) VALUES ('kumar','sharma', 20, 10000, 'bangalore');


DEFAULT VALUE constaint
------------------------------

drop table employee;

CREATE TABLE employee (
firstname varchar(20) NOT NULL,
middlename varchar(20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar(20) DEFAULT 'banglore' 
);

INSERT INTO employee(firstname, lastname, age, salary, location) V
ALUES ('kapil','sharma', 28, 10000, 'hyderabad');

select * from employee;

INSERT INTO employee(firstname, lastname, age, salary,
location) VALUES ('kapil','sharma', 28, 10000, 'hyderabad');

manually null is allowed
-----------------------------
INSERT INTO employee(firstname, lastname, age, salary,
location) VALUES ('kapil','sharma', 28, 10000, null);

select * from employee;

if i dont want to allow null manually too
--------------------------------------------

drop table employee;

CREATE TABLE employee (
firstname varchar(20) NOT NULL,
middlename varchar(20),
lastname varchar(20) NOT NULL,
age int NOT NULL,
salary int NOT NULL,
location varchar(20) NOT NULL DEFAULT 'banglore' 
);

 null is not allowed
-----------------------------
INSERT INTO employee(firstname, lastname, age, salary,
location) VALUES ('kapil','sharma', 28, 10000, null);

takeaway
------------

CRUD operations

simple inserts

multiple inserts

datatype mismatch

NULL and NOT NULL

Default values

Not null and Default



