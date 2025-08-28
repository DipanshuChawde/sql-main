Session 10
--------------------

select * from student where location = 'bangalore'

//to get people who are not from bangalore

select * from student where location != 'bangalore'

//get all courses which has the word 'data'

select * from courses where course_name like '%data';

//get all courses which do not have the word 'data'

select * from courses where course_name not  like '%data%';

//all students from bangalore who joined through linkedin and have less than 8 years of experience

select * from students where years_of_exp < 8 amd source_of_joining ='linkedin' and location='bangalore';

// I want all people who do not fall between 8 to 12 years of experience.

select * from students.where.years_of_exp .<. 8.or.years_of_exp >.12;

select * from students where years_of_exp between 8 and 12;

select * from students where years_of_exp not between 8 and 12;

//get list of students who are working for flipkart, walmart or microsoft

select * from students where student_company='flipkart' or student_company='walmart' or student_company='microsoft';

select * from students where student_company in ('flipkart', 'walmart', 'microsoft' );

select * from students where student_company not in ('flipkart', 'walmart', 'microsoft');


CASE 
----------------

if a course is more than 4 months we categorize it as masters program else it is a diploma

select course_id, course_name, course_fee,
CASE
WHEN course_duration_months > 4 THEN 'masters'
ELSE 'diploma'
END as course_type
from courses;

// people working for walmart, flipkart, microsoft we want to say product based and all others service based.

select student_id, student_fname, student_lname, student_company, 
CASE
WHEN student_company in ('flipkart', 'walmart', 'microsoft' ) THEN 'product based'
ELSE 'service based'
END as company_type
FROM students;


select student_id, student_fname, student_lname, student_company,
CASE
WHEN student_company in ('flipkart', 'walmart', 'microsoft') THEN 'product based'
WHEN student_company is NULL THEN 'invalid company'
ELSE 'service based'
END as company_type
FROM students;


-- ---------more operator---------------------
-- <> is a comparison operator in SQL.

-- It means “not equal to” (same as !=).
 select student_fname, location from students where location <> 'pune';
 select student_fname , student_company from students where student_company <> 'tcs';


-- -------------------------------------------------------------------------
-- In MySQL, REGEXP (or RLIKE, they’re the same) is used in the WHERE clause to match a string column against a regular expression pattern.

-- It’s more powerful than LIKE, because you can define flexible rules.
-- Some common regex patterns in MySQL:

-- ^ → start of string
-- $ → end of string
-- . → any single character
-- [...] → any character in the set
-- | → OR
-- *, +, {n,m} → repetition

--Examples:

-- Find names starting with 'A'
select student_fname from students where student_fname regexp '^H';

-- Find names ending with 'n'
select student_fname from students where student_fname regexp 'bh$';
select student_fname,batch_date from students where batch_date regexp '^2025';

-- LIKE uses wildcards: % means “any sequence of characters”.
-- REGEXP uses regular expressions, where % has no special meaning
select student_fname,batch_date from students where batch_date regexp '%-05-%'; -- gives Empty set (0.00 sec) 
select student_fname,batch_date from students where batch_date like '%-05-%'; -- gives output

-- Find names containing 'an'
select student_fname,batch_date from students where student_fname regexp 'hi'; 
select student_fname,batch_date from students where student_fname like 'hi'; -- find exactly like hi

-- Find names that start with J and are exactly 4 letters
select student_fname from students where student_fname regexp '^r....$';
select student_fname from students where student_fname regexp '^r....';
select student_fname from students where student_fname regexp '^r..';

select student_fname from students where student_fname regexp '^..'; --gives all names
select student_fname from students where student_fname regexp '^..$'; --names with 2 char
select student_fname from students where student_fname regexp '^....$'; --names with 4 char
select student_fname from students where student_fname regexp '^..........$';

-- Find names containing 'Ann' or 'Anna'
SELECT name FROM employees WHERE name REGEXP 'Ann(a)?';




-- Match 'color' or 'colour'
WHERE word REGEXP 'colou?r';

-- matches shi, shu, or sha
REGEXP 'sh(i|u|a)'

-- matches ab, abab, ababab, etc.
REGEXP '(ab)+'  

-- Without parentheses, ab+ would mean a followed by one or more b's (abb, abbb …).