Session - 7
------------------

SELECT DISTINCT source_of_joining from students ORDER BY enrollment_date desc;  this will not work why---------


DISTINCT & ORDER BY

SELECT source_of_joining FROM students;----------------------

order of execution for above(SELECT source_of_joining FROM students;)
------------------------------------------------------------------------

FROM  (LOADING THE TABLE)

SELECT (PROJECTING source_of_joining)

SELECT source_of_joining, enrollment_date FROM students;-------------------

order of execution for (SELECT source_of_joining, enrollment_date FROM students;)
-----------------------------------------------------------------------------------

FROM (LOADING THE TABLE)

SELECT (PROJECTING source_of_joining,enrollment_date)


SELECT source_of_joining, enrollment_date FROM students order by enrollment_date;-----------------

order of execution for (SELECT source_of_joining, enrollment_date FROM students order by enrollment_date;)
-----------------------------------------------------------------------------------------------------------

FROM (LOADING THE TABLE)
select * from students;

SELECT (PROJECTING source_of_joining,enrollment_date)
select source_of_joining, enrollment_date from students;

order by (based on enrollment_date it will order by)
select source_of_joining, enrollment_date from students order by enrollment_date


now i dont want enrollment_dateto be displayed see wow it works internally
----------------------------------------------------------------------------

SELECT source_of_joining  FROM students order by enrollment_date;------------------

order of execution (SELECT source_of_joining  FROM students order by enrollment_date;)
-----------------------------------------------------------------------------------------

FROM (LOADING THE TABLE)
select * from students;

SELECT (PROJECTING source_of_joining, enrollment_date)
select source_of_joining, enrollment_date from students;

order by (based on enrollment_date it will order by)
select source_of_joining from students order by enrollment_date


SELECT DISTINCT source_of_joining enrollment_date FROM students order by enrollment_date;---------this wont work

order of execution (SELECT DISTINCT source_of_joining enrollment_date FROM students order by enrollment_date;)---------this wont work see why
-------------------------------------------------------------------------------------------------------

FROM (LOADING THE TABLE)
select * from students;

SELECT (PROJECTING source_of_joining, enrollment_date)
select source_of_joining, enrollment_date from students;

DISTINCT
select DISTINCT source_of_joining from students; (i want this) this will work

select DISTINCT source_of_joining, enrollment_date from students;(but processing internally this) 
even this will also work but distinct will work on combination of both column 

order by (based on enrollment_date it will order by)
select source_of joining from students order by enrollment_date

logically query goes wrong so system gives error sys is smart
