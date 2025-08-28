varchar (number of char)
Maximum and Minimum Values for INT in MySQL
In MySQL, the INT data type stores whole numbers.
It can be either SIGNED (can store both positive and negative values) or UNSIGNED (only positive values, but double the range).

INT (SIGNED)
Default in MySQL is SIGNED.

Minimum Value	        Maximum Value
-2,147,483,648      	2,147,483,647

👉 This is because INT uses 4 bytes (32 bits).

2INT (UNSIGNED)
UNSIGNED removes negative numbers, allowing a bigger positive range.

Minimum Value	       Maximum Value
0	                   4,294,967,295

🔑 Quick Summary Table:
Type	               Bytes	                    Range
INT                  	4	                        -2,147,483,648 to 2,147,483,647 (SIGNED)
UNSIGNED	            4	                         0 to 4,294,967,295

Syntax Examples

SIGNED INT (default)

CREATE TABLE employees (
    id INT,       -- can store negatives
    salary INT
);

UNSIGNED INT

CREATE TABLE products (
    stock INT UNSIGNED   -- only positive numbers
);


📌 When to use UNSIGNED
✅ UNSIGNED is perfect for things that cannot be negative:

Counts (inventory)
IDs
Quantities


✅ You can Store Negative Values in INT in SQL?


By default, INT in MySQL is SIGNED, meaning it supports both positive and negative values.

Example: Storing Negative Values in INT

CREATE TABLE transactions (
    id INT,
    amount INT
);
Insert Positive and Negative Values:

INSERT INTO transactions (id, amount)
VALUES
(1, 500),     -- Positive value
(2, -250);    -- Negative value

Output (Sample Table Data):
id	amount
1	500
2	-250

When You CANNOT Store Negative Numbers
If you explicitly define the column as UNSIGNED, then negative numbers are not allowed.

Example: UNSIGNED INT (No Negatives Allowed)

CREATE TABLE stock (
    id INT,
    quantity INT UNSIGNED
);

INSERT INTO stock (id, quantity) VALUES (1, -10);
❌ This will throw an error:


ERROR 1264 (22003): Out of range value for column 'quantity'
Summary Table:
INT Type                   	Min Value                    	Max Value
SIGNED                     	-2,147,483,648	                2,147,483,647
UNSIGNED	                 0	                            4,294,967,295

-- ---------my class ex--------------------------------------------

 create table intDataType(
    tinyintD tinyint,
    smallintD smallint,
    midintd mediumint,
     intD int,
    bigintd bigint
 );


 INSERT INTO tinyint_demo (value) VALUES (100), (-100);