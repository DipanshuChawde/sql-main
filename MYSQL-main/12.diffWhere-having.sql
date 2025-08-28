Where vs Having clause in SQL
--------------------------------

select source_of_joining, count(*) as total from students group by source_of_joining;

--I want to know the lead sources through with more  than 1 person has registered.

select source_of_joining, count(*) as total from students group by source_of_joining where total > 1; ----error

--above will not work... because
--where clause is used to filter the individual records before aggregation ..work befor aggregation ...cant understand grouping...


select source_of_joining, count(*) as total from students group by source_of_joining having total > 1; 


--I want to know the count of people who registered through linkedIN

select source_of_joining, count(*) as total from  students group by.source_of_joining having source_of_joining = 'linkedin';
--but here all grouping is done to retrive one source_of_joining ....
--so here better option is use where clause

select source_of_joining, count(*) as total from students where source_of_joining = 'linkedin' group by source_of_joining;

-- can we use where and having in same query
--------------------------------------------------
--the locations from which more than 1 student has joined & the students experience is more than 10 years

select location, count (*) as total from students where years_of_exp >10 group by location having total >1;

select location, count (*) as total from students where years_of_exp >5 group by location having total >1;

--important do filtering as soon as possible so we do not do havy crunching and latter filtering.


-----where is used before group by and do filtering on individual records

-----having is used after group by and do filtering on aggregated records.

------we can use where and having in the same query also. 

------where is more performant than having ..