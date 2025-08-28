SQL SESSION 15
----------------------

RANK & DENSE RANK
---------------------------

CREATE TABLE employee (
firstname varchar(20),
lastname varchar(20),
age int,
salary int,
location varchar(20)
);

INSERT INTO employee VALUES ('sachin','sharma', 28, 10000, 'bangalore');

INSERT INTO employee VALUES ('shane','warne', 30, 20000, 'bangalore');

INSERT INTO employee VALUES ('rohit','sharma', 32, 30000, 'hyderabad');

INSERT INTO employee VALUES ('shikhar','dhawan', 32, 25000, 'hyderabad');

INSERT INTO employee VALUES ('rahul','dravid', 31, 20000, 'bangalore');

INSERT INTO employee VALUES ('saurabh','ganguly', 32, 15000, 'pune');

INSERT INTO employee VALUES ('kapil', 'dev',34, 10000, 'pune');


select firstname, lastname, salary, row_number() over (order by salary desc) from employee;

select firstname, lastname, salary, RANK() over (order by salary desc) from employee;

select firstname, lastname, salary, DENSE_RANK() over (order by salary desc) from employee;


if there are no duplicates then row number, rank and dense rank lead to similar results ..

only the difference comes when there are duplicates ..

rank - for duplicates same rank is assigned and the for the next entry it skips the ranks ..

dense rank - it does not skip any ranks in between


whenever you do not have duplicates use row_num

there is some competition and I want find the top 3 positions.. to give trophy 
marks DENSE_RANK rank 
100 - 1 - 1  
100 - 1 - 1  
98  - 2 - 3  
97  - 3 - 4  
97  - 3 - 4  
96  - 4 - 6

so to use row_number , rank or DENSE_RANK depents on business requirements....
for all three row_number , rank or DENSE_RANK partition by is optional but order by is compulsary
