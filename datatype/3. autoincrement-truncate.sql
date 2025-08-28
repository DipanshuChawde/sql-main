You inserted and deleted rows

If you had inserted rows with IDs 11 to 29 before, then deleted them, MySQL still remembers the highest auto-increment value it has used and starts from 30.

You explicitly inserted IDs

If you inserted a record manually with student_id = 29 at some point, MySQL will set the next auto-increment to 30 even if rows 11–28 never existed.

Transaction rollback

In some storage engines (especially InnoDB), if an insert was attempted but rolled back, the auto-increment value is still consumed.

TRUNCATE vs DELETE

DELETE keeps the counter; TRUNCATE resets it.

If you used DELETE instead of TRUNCATE, the IDs won’t reset.
   

CREATE TABLE students_demo (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    course VARCHAR(50)
);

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

INSERT INTO students_demo (student_name, course) VALUES
('Jasprit Bumrah', 'Full Stack'),    
('Yuzvendra Chahal', 'Data Science'), 
('Ravindra Jadeja', 'AI & ML'),       
('Hardik Pandya', 'Full Stack'),      
('Shubman Gill', 'Python'); 


select * from students_demo;

set sql_safe_updates=0;

delete from students_demo where student_name like 'MS%';

delete from students_demo where course like 'pl%';


INSERT INTO students_demo (student_name, course) VALUES
('Jasprit Bumrah', 'Full Stack'),    
('Yuzvendra Chahal', 'Data Science');

INSERT INTO students_demo (student_name, course) VALUES 
('Ravindra Jadeja', 'AI & ML'),       
('Hardik Pandya', 'Full Stack');

 INSERT INTO students_demo (student_name, course) VALUES
('Shubman  g Gill', 'Python'); 

delete from students_demo where student_name like 'yu%';

delete from students_demo;

delete from students_demo where student_name like 'sh%';

select * from students_demo;

alter table students_demo auto_increment= 16;
alter table students_demo auto_increment= 1;

-- -----------------------
if your table currently has a row with student_id = 16 (or any number greater than 1), then:


ALTER TABLE students_demo AUTO_INCREMENT = 1;
will have no effect — MySQL will just keep using 17 as the next ID.

TRUNCATE TABLE students_demo;


-- --------------in detail not for class------------------------

When you delete rows, MySQL does not lower the auto-increment counter by itself.
You have to manually reset it using:


ALTER TABLE students_demo AUTO_INCREMENT = new_value;

Example for your case:
If the last AUTO_INCREMENT was 15, and you deleted IDs 15, 14, and 13,
your highest remaining ID is 12.
To make the next insert start at 13, you run:

ALTER TABLE students_demo AUTO_INCREMENT = 13;

Key points:
You can set AUTO_INCREMENT to any number higher than the current max existing ID in the table.

MySQL will not allow you to set it lower than the max existing ID (to prevent duplicate PK errors).

No built-in “automatic shrink to max ID + 1” setting exists — it’s always a manual action.

-- -------------SQL snippet that automatically finds the current max ID and sets auto_increment accordingly — 

Here’s a single-command solution that resets AUTO_INCREMENT to start from the next number after the current maximum in the table:


SET @max_id = (SELECT IFNULL(MAX(student_id), 0) + 1 FROM students_demo);
SET @sql = CONCAT('ALTER TABLE students_demo AUTO_INCREMENT = ', @max_id);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


How it works:
MAX(student_id) → finds the highest existing ID.

If the table is empty, IFNULL(..., 0) makes it 0 so it starts from 1.

Adds + 1 so the next inserted row will get that number.

Builds the ALTER TABLE ... AUTO_INCREMENT = X statement dynamically.

Executes it immediately.

💡 This way, if you:

Delete the last few rows,

Or bulk delete in the middle,

…you can just run this script to auto-adjust the counter without checking manually.

-------------- one-line version without variables, so you can just copy-paste and run directly each time

Here’s the one-line version that sets the AUTO_INCREMENT to the next number after the current max student_id:

ALTER TABLE students_demo AUTO_INCREMENT = (SELECT IFNULL(MAX(student_id), 0) + 1 FROM students_demo);

Note:
Some MySQL versions don’t allow a SELECT directly inside ALTER TABLE like this.
If yours doesn’t, you’ll have to use the multi-step variable method I gave earlier.

If it is supported on your version, this single line will:

Start from 1 if the table is empty

Start from max_id + 1 if there are existing records

-- ------------- version that works in all MySQL versions without worrying about compatibility? That would be the safest.

Here’s the safe version that works in all MySQL versions, even if ALTER TABLE doesn’t allow a subquery:

-- Step 1: Find the next ID
SET @next_id = (SELECT IFNULL(MAX(student_id), 0) + 1 FROM students_demo);

-- Step 2: Build the ALTER statement
SET @sql = CONCAT('ALTER TABLE students_demo AUTO_INCREMENT = ', @next_id);

-- Step 3: Run the ALTER
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
How to use:
Copy and run the whole block.

It will:

Get the highest student_id in the table

Add 1 to it

Reset the AUTO_INCREMENT counter to that value

Your next inserted row will get exactly that number.

If you want, I can extend this so it works for any table and column name you give it, so you don’t have to rewrite it every time.
That would make it a reusable MySQL “function” for auto-increment reset.

Do you want me to make that reusable version?



