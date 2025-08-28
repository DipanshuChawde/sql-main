use batch12pm;
show tables;

CREATE TABLE students_demo (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    course VARCHAR(50)
);
select * from students_demo;

INSERT INTO students_demo (student_name, course) VALUES
('Rohit Sharma', 'Full Stack'),
('Virat Kohli', 'Data Science'),
('MS Dhoni', 'AI & ML'),
('Shikhar Dhawan', 'Python'),
('Kapil Dev', 'Power BI'),
('Brian Lara', 'Excel'),
('Carl Hooper', 'Java'),
('Saurabh Ganguly', 'Cypress'),
('HL Rahul', 'Postman'),
('Rishabh Pant', 'Playwright');

set sql_safe_updates=0;
set sql_safe_updates=1;

delete from students_demo where student_name like 'ri%';
delete from students_demo where student_name like 'hl%';

INSERT INTO students_demo (student_name, course) VALUES ('Rishabh Pant', 'Playwright');


delete from students_demo where student_name like 'ri%';

INSERT INTO students_demo (student_name, course) VALUES
('Jasprit Bumrah', 'Full Stack'),    
('Yuzvendra Chahal', 'Data Science'), 
('Ravindra Jadeja', 'AI & ML'),       
('Hardik Pandya', 'Full Stack'),      
('Shubman Gill', 'Python'); 



delete from students_demo where course like 'py%';
select * from students_demo;

alter table students_demo auto_increment=16;

delete from students_demo where course like 'fu%';

INSERT INTO students_demo (student_name, course) VALUES
('Jasprit Bumrah', 'Full Stack'),  
('Hardik Pandya', 'Full Stack'),   
('Rohit Sharma', 'Full Stack');

alter table students_demo auto_increment=30;

delete from students_demo; -- delete all records one by one 

truncate table students_demo; -- delete table and recreate table with same srtuture