Joins
-------------------
Inner , Left outer ,Right outer, full outer join, cross join


2 tables---------
Courses and Students

I want to know in which course rahul has enrolled.

students----------
student_fname, selected_course 
rahul, 1

Courses----------
course_id, course_name
1,big data

select course_name from courses where course_id = (select selected_course from students where student_fname='rahul');
---------IN--------------
I want the course opted by the student joined from linkdin
mysql> select course_name from courses where course_id = (select selected_course from students where source_of_joining='linkedin');
ERROR 1242 (21000): Subquery returns more than 1 row
mysql> select course_name from courses where course_id IN (select selected_course from students where source_of_joining='linkedin');
--
select course_name from courses where course_id in (select selected_course from students where student_company = 'wipro');
select course_name from courses where course_id in (select selected_course from students where years_of_exp >10);
select course_name from courses where course_id in (select selected_course from students where student_company = 'walmart');

---------not in------------
select course_name from courses where course_id not in (select selected_course from students where years_of_exp >10);
select student_id, student_fname, student_lname, years_of_exp, selected_course,student_company,source_of_joining from students;
select * from courses;

-- ---------------------------------------------------------------------------------------------------------
in students table selected_course
in courses table course_id

select students.student_fname, students.student_lname, courses.course_name from students 
join courses on students.selected_course = courses.course_id;


by default it is a inner join ..

only the matching records are considered. Non matching records are discarded.


Left outer join
-------------------------

all the matching records are considered
+
all the non matching records in the left table which does not have the match in the right

to shoe it if i want to delete id 2 from courses it will not get deleted 
delele from courses where course_id=2; --not able to do

so i recerate both table with out key constraints

create table students_latest as select * from students;
create table courses_latest as select * from courses;

select * from courses_lates;
decs courses_latest;
delele from courses where course_id=2;

inner join
----------------------
select students_latest.student_fname, students_latest.student_lname, courses_latest. course_name 
from students_latest join courses_latest on students_latest.selected_course .= courses_latest.course_id;

left outer join
-----------------

all the matching records from left and right table are considered
+
all the non matching records in the left table which does not have the match in the right padded with null ...

select students_latest.student_fname, students_latest.student_lname, courses_latest. course_name 
from students_latest left join courses_latest on students_latest.selected_course = courses_latest.course_id;


right outer join
-----------------------

all the matching records from left and right table are considered
+
all the non matching records in the right table which does not have the match in the left padded with null ...

select students_latest.student_fname, students_latest.student_lname, courses_latest.course_name 
from students_latest right join courses_latest on students_latest.selected_course = courses_latest.course_id;


full outer join
---------------------------

all the matching records
+
non matching records from left
+
non matching records from right

select students_latest. student_fname, students_latest. student_lname, courses_latest.course_name 
from students_latest left join courses_latest on students_latest.selected_course = courses_latest.course_id
union
select students_latest. student_fname, students_latest. student_lname, courses_latest.course_name 
from students_latest right join courses_latest on students_latest.selected_course = courses_latest.course_id;

cross join
----------------
students_latest =4 records
students_latest = 7 records
cross join table =4*7 = 28 records

select * from students_latest join courses_latest;