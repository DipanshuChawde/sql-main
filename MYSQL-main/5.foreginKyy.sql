Session 5 
-------------

Foreign key constraints
----------------------------

Students Table

student_id
student_fname
student_lname
student_mname
student_email
student_phone
student_alternate_phone
enrollment_date
years_of_exp
student_company
batch_date
source_of_joining
location varchar(30)

table
----------

I

create table students (
student_id int AUTO_INCREMENT,
student_fname varchar(30) NOT NULL,
student_lname varchar(30) NOT NULL,
student_mname varchar(30),
student_email varchar(30) NOT NULL,
student_phone varchar(15) NOT NULL,
student_alternate_phone varchar(15),
enrollment_date TIMESTAMP NOT NULL,
years_of_exp int NOT NULL,
student_company varchar(30),
batch_date varchar(30) NOT NULL,
source_of joining varchar(30) NOT NULL,
location varchar(30) NOT NULL,
primary key (student_id),
unique key (student_email)
);


TIMESTAMP-if not entered then take current timestampt
desc students;


students seed data set-1
-----------------------------

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values('rohit', 'Sharma',
'rohit@gmail.com', '9191919191', 6, 'walmart', '5-02-2021',
'linkedin', 'bangalore' );

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values('virat', 'kohli',
'virat@gmail.com', '9292929292', 3, 'flipkart', '5-02-2021',
'linkedin', 'hyderabad' );

insert into students(student_fname, student_lname, student_email,student_phone, years_of_exp, batch_date, source_of_joining,location)
values ('shikhar', 'dhawan', 'shikhar@gmail.com', '9393939393', 12, '19-02-2021', 'google', 'bangalore');



insert into students (student_fname, student_lname, student_email,student_phone, years_of_exp, student_company, batch_date,source_of_joining, location) 
values('rahul', 'dravid','rahul@gmail.com', '9494949494', 8, 'walmart', '19-02-2021', 'quora','chennai' );

insert into students (student_fname, student_lname, student_email,student_phone, years_of_exp, student_company, batch_date,source_of_joining, location) 
values('kapil', 'dev','kapil@gmail.com', '9291292292', 15, 'microsoft', '5-02-2021','friend', 'pune' ),
('brian', 'lara', 'brian@gmail.com', '9291297292', 18, 'tcs','5-02-2021', 'youtube', 'pune' ),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 20, 'wipro','19-02-2021', 'youtube', 'pune'),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492', 14,'wipro', '19-02-2021', 'google', 'chennai')


Select Statement
--------------------------

select student_id, enrollment_date, student_fname, student_email,years_of_exp, student_company, batch_date, source_of_joining,
location from students;

Courses Table
--------------------
create table courses(
course_id int NOT NULL,
course_name varchar (30) NOT NULL,
course_duration_months int NOT NULL,
course_fee int NOT NULL,
PRIMARY KEY(course_id)
);

Seed data
--------------------

insert into courses values(1, 'big data', 6, 50000);

insert into courses values(2, 'web development', 3, 20000);

insert into courses values(3, 'data science', 6, 40000);

insert into courses values(4, 'devops', 1, 10000);



drop table students;
----------------------------

create table students (
student_id int AUTO_INCREMENT,
student_fname varchar(30) NOT NULL,
student_lname varchar(30) NOT NULL,
student_mname varchar(30),
student_email varchar(30) NOT NULL,
student_phone varchar(15) NOT NULL,
student_alternate_phone varchar(15),
enrollment_date TIMESTAMP NOT NULL,
selected_course int NOT NULL DEFAULT 1, ------------
years_of_exp int NOT NULL,
student_company varchar(30),
batch_date varchar(30) NOT NULL,
source_of_joining varchar(30) NOT NULL,
location varchar(30) NOT NULL,
primary key (student_id),
unique key (student_email)
);

students seed data set-2
---------------------------------

įnsert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, student_company,
batch_date, source_of_joining, location) values('rohit', 'Sharma',
'rohit@gmail.com', '9191919191', 2, 6, 'walmart', '5-02-2021',
'linkedin', 'bangalore' );

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values('virat', 'kohli',
'virat@gmail.com', '9292929292', 3, 'flipkart', '5-02-2021',
'linkedin', 'hyderabad' );

insert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, batch_date,
source_of_joining, location) values('shikhar', 'dhawan',
'shikhar@gmail.com', '9393939393', 3, 12,'19-02-2021', 'googlep
'bangalore' ) ;

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values ('kapil', 'dev',
'kapil@gmail.com','9291292292', 15, 'microsoft', '5-02-2021',
'friend', 'pune' ),
('brian', 'lara', 'brian@gmail.com', '9291297292', 18, 'tcs',
5-02-2021', 'youtube', 'pune' ),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 20, 'wipro',
'19-02-2021', 'youtube', 'pune' ),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492', 14,
'wipro', '19-02-2021', 'google', 'chennai');



select-----------
select student_id, enrollment_date, selected_course, student_fname,
years_of_exp, student_company, batch_date, source_of_joining,
location from students;

if i enter for course 5 it will get entered but not correct
-------------------------------------------------------------
insert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, student_company,
batch_date, source_of_joining, location) values('jaspreet', 'bumrah'
'jaspreet@gmail.com', '9595959595', 5, 13, 'walmart', '19-02-2021'
'quora', 'chennai');

so need foreign key
---------------------

drop table students;-----------------

create table students (
student_id int AUT@ INCREMENT,
student_fname varchar(30) NOT NULL,
student_lname varchar(30) NOT NULL,
student_mname varchar(30),
student_email varchar(30) NOT NULL,
student_phone varchar (15) NOT NULL,
student_alternate_phone varchar(15),
enrollment_date TIMESTAMP NOT NULL,
selected_course int NOT NULL DEFAULT 1,
years_of_exp int NOT NULL,
student_company varchar(30),
batch_date varchar(30) NOT NULL,
source_of_joining varchar(30) NOT NULL,
location varchar(30) NOT NULL,
primary key (student_id),
unique key (student_email),
FOREIGN KEY(selected_course) REFERENCES courses(course_id)
);


desc students;


students seed data set-2
---------------------------------

įnsert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, student_company,
batch_date, source_of_joining, location) values('rohit', 'Sharma',
'rohit@gmail.com', '9191919191', 2, 6, 'walmart', '5-02-2021',
'linkedin', 'bangalore' );

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values('virat', 'kohli',
'virat@gmail.com', '9292929292', 3, 'flipkart', '5-02-2021',
'linkedin', 'hyderabad' );

insert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, batch_date,
source_of_joining, location) values('shikhar', 'dhawan',
'shikhar@gmail.com', '9393939393', 3, 12,'19-02-2021', 'googlep
'bangalore' ) ;

insert into students (student_fname, student_lname, student_email,
student_phone, years_of_exp, student_company, batch_date,
source_of_joining, location) values ('kapil', 'dev',
'kapil@gmail.com','9291292292', 15, 'microsoft', '5-02-2021',
'friend', 'pune' ),
('brian', 'lara', 'brian@gmail.com', '9291297292', 18, 'tcs',
5-02-2021', 'youtube', 'pune' ),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 20, 'wipro',
'19-02-2021', 'youtube', 'pune' ),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492', 14,
'wipro', '19-02-2021', 'google', 'chennai');



select-----------
select student_id, enrollment_date, selected_course, student_fname,
years_of_exp, student_company, batch_date, source_of_joining,
location from students;

if i enter for course 5 it will give error
-------------------------------------------------------------
insert into students (student_fname, student_lname, student_email,
student_phone, selected_course, years_of_exp, student_company,
batch_date, source_of_joining, location) values('jaspreet', 'bumrah'
'jaspreet@gmail.com', '9595959595', 5, 13, 'walmart', '19-02-2021'
'quora', 'chennai');


parent -- courses
child -- students


scenario--- if no one is opted for course id 4 then i can delete that course from course table 
but one student opted for course 2 and trainer is not available and want to delete for course 2 i cant not 
delete as it is foreign key of other table having student for that course

delete from courses where id=2; -----error
delete from courses where id=4; --------- deleted


parent --- courses
child --- students

the foreign key constraint is used to prevent actions that would
destroy links between two tables ..

A foreign key is a field in one table that refers to the primary
key in another table.

selected_course is a foreign key in students table which refers
to course_id (primary key) in courses table.

the table with the foreign key is called the child table,
the table with primary key is called the parent or referenced
table.

NOT NULL
UNIQUE KEY
PRIMARY KEY
FOREIGN KEY
CHECK CONSTRAINT (not supported in mysql)


constraints are used to limit the type of data that can go into a table.

This ensures the accuracy and reliability of the data is maintaineed.

If there is any violation then the action is aborted.


