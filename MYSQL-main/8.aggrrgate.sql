Session 8 
-----------------

Aggregate Functions
----------------------

group by , count , min, max, avg, sum 
--------------------------------------

select count(*) from students;

select count(student_company) from students;

select count student_company from students;

select distinct student_company from students;
select count(distinct student_company) as num_company from students;

-- COUNT(DISTINCT column) in MySQL does not count NULL as a distinct value.
-- But SELECT DISTINCT column does include NULL as one of the distinct results.

select count(distinct location) from students;

select count(distinct source_of_joining) from students;

select batch_date from students;

select count(*) from students where batch_date like '19-%';

select count(*) from students where batch_date like '%-02-%';



group By
---------------

group by

what I want is to know that how many people have joined my course got to know about me through

linkedin - 5

google - 2

quora - 1

source_of_joining

select source_of_joining, count(*) from students GROUP BY source_of_joining;

select location, count(*) from students group by location;

- this will not work because what ever written in group by should be the part of select like source_of_joining-------------
select location, count(*) from students group by source_of_joining;


-- group by on 2 column 
-- want to know the Count the number of students for each unique combination of location and source of joining. 
select location, source_of_joining, count(*) from students group by location, source_of_joining;

how many people enroll for verious courses-------
select selected_course, count(*) from students group by selected_course;


select batch_date, selected_course from students;

select batch_date, selected_course, count(*) from students group by batch_date, selected_course;

how many courses sold on dates count 
select batch_date, selected_course,count(*) from students group by batch_date, selected_course;


-- Count the number of students per course for each month and year.
SELECT YEAR(batch_date) AS year, MONTH(batch_date) AS month, selected_course, COUNT(*) AS total_students 
FROM students GROUP BY YEAR(batch_date), MONTH(batch_date), selected_course;

-- If you want month names instead of numbers:
SELECT YEAR(batch_date) AS year, MONTHNAME(batch_date) AS month_name, selected_course,COUNT(*) AS total_students
FROM students GROUP BY YEAR(batch_date), MONTH(batch_date), selected_course;


-- if you want results sorted in proper year-month order, you should still use YEAR() and MONTH() in the ORDER BY clause, 
-- even if you display MONTHNAME().
SELECT YEAR(batch_date) AS year, MONTHNAME(batch_date) AS month_name, selected_course, COUNT(*) AS total_students
FROM students GROUP BY YEAR(batch_date), MONTHNAME(batch_date), selected_course
ORDER BY YEAR(batch_date), MONTHNAME(batch_date);



MIN and MAX
-----------------

select MIN(years_of_exp) from students;
select MAX(years_of_exp) from students;

-- this wont work
select MIN(years_of_exp), student_fname from students;

select student_fname from students order by years_of_exp limit 1; --works

-- SELECT student_fname FROM students ORDER BY years_of_exp LIMIT 1;
-- This orders all rows by years_of_exp ascending.
-- If there’s a tie (two students with the same minimum value), MySQL will pick one arbitrarily, unless you specify a secondary sort.
-- The row returned depends on how MySQL reads the data internally — there’s no guarantee which tied record comes first.
-- To make it deterministic, add another column in ORDER BY, for example:
-- SELECT student_fname FROM students ORDER BY years_of_exp, student_id LIMIT 1;


-- each source of joining I want to get max experience
select source_of_joining, MAX(years_of_exp) from students group by source_of_joining;

SUM 
------------
total of experiance group by sourse of joining
select source_of_joining, sum(years_of_exp) from students group by source_of_joining;

AVG
---------

select source_of_joining, AVG(years_of_exp) .from students group by source_of_joining;

select location, AVG(years_of_exp) from students group by location;

select student_company, AVG(years_of_exp) from students group by student_company;