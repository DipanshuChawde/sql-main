SQL Session 14 - ROW NUMBER
------------------------------

CREATE TABLE employee (
firstname varchar(20),
lastname varchar(20),
age int,
salary int,
location varchar(20)
);

INSERT INTO employee VALUES ('sachin','sharma', 28, 10000, 'bangalore' ) ;

INSERT INTO employee VALUES ('shane','warne', 30, 20000, 'bangalore' ) ;

INSERT INTO employee VALUES ('rohit', 'sharma', 32, 30000, 'hyderabad');

select firstname, lastname, salary, row_number() over(order by salary desc) as row_num from employee;


-- find the 5th highest salary

select * from (select firstname, lastname, salary, row_number() over (order by salary desc) as rownum from
employee) temptable where rownum = 5;


-- the problem statement is to assign row number for partitions based on each location ..
select firstname, lastname, salary, row_number() over(partitions by location desc) from employee;

-- the problem statement is to assign row number for partitions based on each location and salary ..
select firstname, lastname, salary,location, row_number() over(partition by location order by salary desc) as row_num from employee;

-- I want to find the highest salary getters at each location
select * from 
(select firstname, lastname, salary,location, row_number() over(partition by location order by salary desc) as row_num from employee)
temptable
where row_num = 1;


--when we use row_number
    --we should be using the order by clause 
    --we can also use the partition by - optional
    --the rownumber starts from 1 for every partition