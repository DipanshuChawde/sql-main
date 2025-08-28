--from works table
Stored procedure Function1 to find out details of worker from a given company



mysql> delimiter $$
mysql> create procedure empdtls()
    -> begin
    -> select w.emp_name, w.Comp_Name, w.salary, e.street,e.city from works w, employee e where w.emp_name=e.emp_name;
    -> end $$
Query OK, 0 rows affected (0.03 sec)

mysql> delimiter ;
mysql> call empdtls();
+----------+-----------+--------+------------+--------+
| emp_name | Comp_Name | salary | street     | city   |
+----------+-----------+--------+------------+--------+
| sachin   | TCS       |  38400 | wakad      | pune   |
| radhika  | Amdocs    |  55000 | wakad      | Pune   |
| rahul    | MBT       |  43000 | meera rd   | Mumbai |
| sunita   | IBM       |  78000 | kothrud    | Pune   |
| sunil    | Infosys   |  68000 | seetaburdi | Nagpur |
| Ajay     | Oracle    |  56000 | ajani      | Mumbai |
+----------+-----------+--------+------------+--------+
6 rows in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql>
-- ----------------------------------------------------------------------------------------------------------------

g. Stored procedure Function2 to find out average salary of worker from a given
company







--------------------------------------------------------------------
command to find list of stored procedure in mysql
mysql> SELECT ROUTINE_NAME
    -> FROM information_schema.ROUTINES
    -> WHERE ROUTINE_TYPE = 'PROCEDURE' AND ROUTINE_SCHEMA = 'db1'
    -> ;
+--------------+
| ROUTINE_NAME |
+--------------+
| avgComSap    |
| empdtls      |
+--------------+
2 rows in set (0.01 sec)