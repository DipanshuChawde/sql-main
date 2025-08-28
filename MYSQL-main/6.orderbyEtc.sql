Session 6
----------------

Distinct
order by
limit
like

Distinct
----------------

select location from students;

select DISTINCT location from students;

select DISTINCT student_company from students;

select DISTINCT  source_of_joining from students;

Order By
-----------------------

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,source_of_joining, location from students ORDER BY years_of_exp;

SELECT student_fname,years_of_exp from students order by 1 desc;


SELECT student_fname,years_of_exp from students order by years_of_exp, student_fname;

select student_fname, years_of_exp, location from students ORDER BY location , student_fname;
select student_fname, years_of_exp, location from students ORDER BY location , student_fname;
select student_fname, years_of_exp, location from students ORDER BY location desc , student_fname;
select student_fname, years_of_exp, location from students ORDER BY location desc , student_fname desc;


limit
----------------

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of_joining, location from students ORDER BY years_of_exp ;
get 3 candidates with least experiance

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of_joining, location from students ORDER BY years_of_exp LIMIT 3;

select selected_course, student_fname, years_of_exp,source_of_joining, location , enrollment_date from students ORDER BY enrollment_date desc limit 5 ;
 select distinct source_of_joining ,student_fname, selected_course years_of_exp, location , enrollment_date from students ORDER BY enrollment_date desc limit 5;

want to know that from which sources last 5 candidates have enrolled. ---------

select selected_course, student_fname, years_of_exp,source_of_joining, location , enrollment_date from students ORDER BY enrollment_date;


want to know that from which sources last 5 candidates have who has more years of exp with different location---------
select selected_course, student_fname, years_of_exp,source_of_joining, location from students ORDER BY years_of_exp;
select selected_course, student_fname, years_of_exp,source_of_joining, location from students ORDER BY years_of_exp desc;
 select selected_course, student_fname, years_of_exp,source_of_joining, location from students ORDER BY years_of_exp desc limit 5;

-- ------------------------------------------------------------------------------

select source_of_joining from students order by enrollment_date DESC LIMIT 5;

-- THIS QUERY WONT WORK(discussed in next session)
select DISTINCT source_of joining from students order by enrollment_date DESC LIMIT 5;
---------
last candidatr joined 

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of joining, location from students ORDER BY enrollment_date DESC LIMIT 1;

select * from students order by enrollment_date LIMIT 0,3; --gives first 3

select * from students order by enrollment_date desc LIMIT 0,3; --gives last 3

select * from students order by enrollment_date  LIMIT 3,2; --------4th and 5th i.e. start from 4th and 2 records


LIKE
-------

% is a wildcard character--------

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of_joining, location from students WHERE student_fname LIKE.'%ra%' ;



select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of joining, location from students WHERE student_fname LIKE 'ra%';

select student_id, enrollment_date, selected_course, student_fname, years_of_exp, student_company, batch_date,
source_of_joining, location from students WHERE student_fname LIKE '%at';

name having 5 char in name-------
_ is a wildcard character _ means any char------

select student_id, enrollment_date, selected_course,
student_fname, years_of_exp, student_company, batch_date, source_of joining, locat ion 
from students WHERE student_fname LIKE '_____'; ----5 underscore () means any 5 char

if data is having % char like name=rohi%t ---------
then how to get it means differentiate % --------

select student_id, enrollment_date, selected_course,
student_fname, years_of_exp, student_company, batch_date,source_of_joining, location from students WHERE student_fname LIKE '%\_at';
(back slash makes difference whether it is wildcard char of char from data)-----------