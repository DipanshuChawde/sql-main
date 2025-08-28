MySQL Numeric Data Types - Detailed Examples
This document contains detailed information and examples for MySQL numeric data types, including positive and negative value inserts and 
memory allocation details.
TINYINT
Storage: 1 byte (Fixed)
Range: Signed: -128 to 127 | Unsigned: 0 to 255
Example SQL:
-- TINYINT Example
CREATE TABLE tinyint_demo (
    value TINYINT
);

-- Insert positive and negative values
INSERT INTO tinyint_demo (value) VALUES (100), (-100);
SMALLINT
Storage: 2 bytes (Fixed)
Range: Signed: -32,768 to 32,767 | Unsigned: 0 to 65,535
Example SQL:
-- SMALLINT Example
CREATE TABLE smallint_demo (
    value SMALLINT
);

-- Insert positive and negative values
INSERT INTO smallint_demo (value) VALUES (30000), (-30000);
MEDIUMINT
Storage: 3 bytes (Fixed)
Range: Signed: -8,388,608 to 8,388,607 | Unsigned: 0 to 16,777,215
Example SQL:
-- MEDIUMINT Example
CREATE TABLE mediumint_demo (
    value MEDIUMINT
);

-- Insert positive and negative values
INSERT INTO mediumint_demo (value) VALUES (8000000), (-8000000);
INT
Storage: 4 bytes (Fixed)
Range: Signed: -2,147,483,648 to 2,147,483,647 | Unsigned: 0 to 4,294,967,295
Example SQL:
-- INT Example
CREATE TABLE int_demo (
    value INT
);

-- Insert positive and negative values
INSERT INTO int_demo (value) VALUES (2000000000), (-2000000000);
BIGINT
Storage: 8 bytes (Fixed)
Range: Signed: ±9,223,372,036,854,775,807 | Unsigned: 0 to 18,446,744,073,709,551,615
Example SQL:
-- BIGINT Example
CREATE TABLE bigint_demo (
    value BIGINT
);

-- Insert positive and negative values
INSERT INTO bigint_demo (value) VALUES (9000000000000000000), (-9000000000000000000);
DECIMAL(10,2)
Storage: Variable (Depends on precision and scale)
Range: Exact numeric, e.g., up to 99999999.99 with DECIMAL(10,2)
Example SQL:
-- DECIMAL Example
CREATE TABLE decimal_demo (
    value DECIMAL(10,2)
);



-- -------------example-----------------------------
1. Numeric Data Types
Used for storing numbers (both integers and floating-point numbers).

a. Integer Types
TINYINT      	1            	-128 to 127                            	0 to 255
SMALLINT     	2            	-32,768 to 32,767                      	0 to 65,535
MEDIUMINT    	3            	-8,388,608 to 8,388,607               	0 to 16,777,215
INT / INTEGER	4            	-2,147,483,648 to 2,147,483,647       	0 to 4,294,967,295
BIGINT       	8            	-9,223,372,036,854,775,808 to           0 to 18,446,744,073,709,551,615
                                 9,223,372,036,854,775,807	

use mypract;
create table signednumeric(
    tiny_v tinyint,
    small_v smallint,
    med_v mediumint,
    int_v int,
    bigint_v bigint   
);

describe signednumeric;


select * from signednumeric;
insert into signednumeric values(-128, -32768,-8388608,-2147483648,-9223372036854775807);
insert into signednumeric values(127, 32767 ,8388607,2147483647,9223372036854775807);
-- out of range 
insert into signednumeric values(127, 32768 ,8388607,2147483647,9223372036854775807);
insert into signednumeric values(-128, -32768,-8388608,-2147483648,-9223372036854775809);

create table unsignednumeric(
    tiny_v tinyint unsigned,
    small_v smallint unsigned,
    med_v mediumint unsigned,
    int_v int unsigned,
    bigint_v bigint unsigned  
);
describe unsignednumeric;

insert into unsignednumeric values(255, 65535,16777215,4294967295,18446744073709551615);
insert into unsignednumeric values(0,0,0,0,0);
-- wrong 
insert into unsignednumeric values(12, 3276,838860,21474836,922337203685477);

