over clause and partition by clause 
---------------------------------------------

CREATE TABLE employee (
firstname varchar(20),
lastname varchar(20),
age int,
salary int,
location varchar(20)
);

INSERT INTO employee VALUES ('sachin','sharma', 28, 10000, 'banga lore' ) ;

INSERT INTO employee VALUES ('shane','warne', 30, 20000, 'bangalore' );

INSERT INTO employee VALUES ('rohit','sharma', 32, 30000, 'hyderabad' ) ;

INSERT INTO employee VALUES ('shikhar','dhawan', 32, 25000, 'hyderabad');

INSERT INTO employee VALUES ('rahul','dravid', 31, 20000, 'bangalore');

INSERT INTO employee VALUES ('saurabh','ganguly', 32, 15000, 'pune');

INSERT INTO employee VALUES ('kapil','dev',34, 10000, 'pune');

-- how many people are from each location and avg salary at each location like bangalore, 3, 16666

select location, count (location) , avg(salary) from employee group by location;


location      count(location)  avg(salary)
bangalore     3                16666.6667
hyderabad     2                27500.0000
pune          2                12500.0000


select firstname, lastname, location, count(location),avg(salary) from employee group by location;

i want following output 
sachin    sharma     bangalore    3    16666.6667
shane     warne      bangalore    3    16666.6667
rohit     sharma     hyderabad    2    27500.0000
shikhar   dhawan     hyderabad    2    27500.0000
rahul     dravid     bangalore    3    16666.6667
saurabh   ganguly    pune         2    12500.0000
kapil     dev        pune         2    12500.0000

select firstname, lastname, location, count(location), avg(salary) from employee group by location; ---error

we can try achieving it using a join ..

select firstname, lastname, location, total_count, avg_salary from employee 
join 
(select location, count(location) as total_count, avg(salary) as avg_salary from employee group by location) temptable 
on 
employee. location = temptable. location;
---but this will also give error as location is ambiguous...

select firstname, lastname, employee. location, total_count, avg_salary from employee 
join 
(select location, count (location) as total_count, avg (salary) as avg_salary from employee group by location) temptable
on
emp loyee. location = temptable. location;
--now this will run


we can use OVER PARTITION BY to achieve this easily

select firstname, lastname, location,
count (location) OVER (PARTITION BY location) as total,
avg(salary) OVER (PARTITION BY location) as average
from employee;

this works like syntact sugur .. that means you are able to achive it with minimum synatxt