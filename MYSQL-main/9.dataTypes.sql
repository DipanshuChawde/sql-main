Session 9 
---------------

decimal
---------------
create table courses_new(
course_id int NOT NULL,
course_name varchar(30) NOT NULL,
course_duration_months decimal(3,1) NOT NULL,
course_fee int NOT NULL,
PRIMARY KEY(course_id)
);

insert into courses_new values(1, 'big data', 6.5, 50000);

insert into courses_new values(2, 'web development', 3.5, 20000);

insert into courses_new values(3, 'data science', 6, 40000);

give example of courses table for duration like 3.5 it will rounded off to nearest number


12.5
3.5
3.52 not included in decimal(3,1) as only one number after decimal point is allowed


TIMESTAMP
----------

update courses_new set course_fee = 40000 where course_id = 2;


select * from courses_new;

what if i want to know time when courses entered?

drop table courses_new;

create table courses_new(
course_id int NOT NULL,
course_name varchar(30) NOT NULL,
course_duration_months decimal(3,1) NOT NULL,
course_fee int NOT NULL,
changed_at TIMESTAMP DEFAULT NOW()
PRIMARY KEY(course_id)
);

insert into courses_new(course_id, course_name, course_duration_months, course_fee) values(1, 'big data', 6.5, 50000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(2, 'web development', 3.5, 20000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(3, 'data science', 6, 40000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(4, 'devops', 10.5, 10000);

what if ------
 update courses_new set course_fee = 45000 where course_id=2;
this will not update TIMESTAMP for new time..... for that we need to update table  
select * from courses_new;

TIMESTAMP on update (NOW() and CURRENT_TIMESTAMP() is same)
------------------------

drop table courses_new;

create table courses_new(
course_id int NOT NULL,
course_name varchar(30) NOT NULL,
course_duration_months decimal(3,1) NOT NULL,
course_fee int NOT NULL,
changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP() ON UPDATE CURRENT_TIMESTAMP(),
PRIMARY KEY(course_id)
);

insert into courses_new(course_id, course_name, course_duration_months, course_fee) values(1, 'big data', 6.5, 50000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(2, 'web development', 3.5, 20000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(3, 'data science', 6, 40000);

insert into courses_new(course_id, course_name, course_duration_months,course_fee) values(4, 'devops', 10.5, 10000);

what if ------
 update courses_new set course_fee = 45000 where course_id=2;
this will update TIMESTAMP for new time
select * from courses_new;






