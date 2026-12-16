Microsoft Windows [Version 10.0.26300.9974]
(c) Microsoft Corporation. All rights reserved.

C:\Users\lenovo>mysql -u root -p
Enter password: *******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 17
Server version: 8.4.13 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| dkte_classwork_db  |
| foodorder_db       |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
6 rows in set (0.01 sec)

--Q1--

mysql> create database mern_web_db;
Query OK, 1 row affected (0.04 sec)

mysql> USE mern_web_db;
Database changed
mysql> CREATE TABLE departments( department_id INT PRIMARY KEY AUTO_INCREMENT, department_name VARCHAR(50) UNIQUE NOT NULL, location VARCHAR(50) NOT NULL );
Query OK, 0 rows affected (0.08 sec)

mysql> CREATE TABLE users (
    ->     id INT PRIMARY KEY AUTO_INCREMENT,
    ->     first_name VARCHAR(50) NOT NULL,
    ->     last_name VARCHAR(50) NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     phone VARCHAR(15) UNIQUE,
    ->     city VARCHAR(50) NOT NULL,
    ->     role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    ->     is_active BOOLEAN DEFAULT TRUE,
    ->     department_id INT,
    ->     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ->     FOREIGN KEY (department_id) REFERENCES departments(department_id)
    -> );
Query OK, 0 rows affected (0.04 sec)

--Q2--

mysql> INSERT INTO departments(department_id,department_name,location) values (1,"IT","Pune");
Query OK, 1 row affected (0.04 sec)

mysql> delete from departments where department_id = 1;
Query OK, 1 row affected (0.04 sec)

mysql> INSERT INTO departments(department_name,location) values ("IT","Pune"),("HR","Mumbai"),("Finance","Nashik"),("Marketing","Nagpur"),("Sales","Kolhapur");
Query OK, 5 rows affected (0.04 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from departments;
+---------------+-----------------+----------+
| department_id | department_name | location |
+---------------+-----------------+----------+
|             2 | IT              | Pune     |
|             3 | HR              | Mumbai   |
|             4 | Finance         | Nashik   |
|             5 | Marketing       | Nagpur   |
|             6 | Sales           | Kolhapur |
+---------------+-----------------+----------+
5 rows in set (0.00 sec)

mysql> INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) values ("Rahul","Patil","rahul@example.com","9000000001","Pune","ADMIN",2);
Query OK, 1 row affected (0.04 sec)

mysql> INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) values ("Priya","Sharma","priya@example.com","9000000002","Mumbai","STAFF",3);
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO users(first_name,last_name,email,phone,city,role,department_id) values ("Amit","Deshmukh","amit@example.com","9000000003","Pune","STAFF",2),("Sneha", "Joshi", "sneha@example.com","9000000004", "Nashik","STAFF",4),("Rohan","Shinde","rohan@example.com","9000000005","Mumbai","ADMIN",3),("Neha","Pawar","neha@example.com","9000000006","Pune","STAFF",2),("Akash","Kadam","akash@example.com","9000000007","Nagpur","STAFF",5),("Pooja","Jadhav","pooja@example.com","9000000008","Kolhapur","STAFF",6),("Aditya","More","aditya@example.com","9000000009","Pune","STAFF",2),("Sakshi","Kulkarni","sakshi@example.com","9000000010","Mumbai","ADMIN",3);
Query OK, 8 rows affected (0.04 sec)
Records: 8  Duplicates: 0  Warnings: 0

--Q3--

mysql> select * from users;
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
|  3 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune     | ADMIN |         1 |             2 | 2026-12-16 12:43:10 |
|  4 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai   | STAFF |         1 |             3 | 2026-12-16 12:44:15 |
|  5 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  6 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik   | STAFF |         1 |             4 | 2026-12-16 12:55:46 |
|  7 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai   | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
|  8 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  9 | Akash      | Kadam     | akash@example.com  | 9000000007 | Nagpur   | STAFF |         1 |             5 | 2026-12-16 12:55:46 |
| 10 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             6 | 2026-12-16 12:55:46 |
| 11 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
| 12 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
10 rows in set (0.04 sec)

--Q4--

mysql> select first_name,last_name,email,phone from users;
+------------+-----------+--------------------+------------+
| first_name | last_name | email              | phone      |
+------------+-----------+--------------------+------------+
| Rahul      | Patil     | rahul@example.com  | 9000000001 |
| Priya      | Sharma    | priya@example.com  | 9000000002 |
| Amit       | Deshmukh  | amit@example.com   | 9000000003 |
| Sneha      | Joshi     | sneha@example.com  | 9000000004 |
| Rohan      | Shinde    | rohan@example.com  | 9000000005 |
| Neha       | Pawar     | neha@example.com   | 9000000006 |
| Akash      | Kadam     | akash@example.com  | 9000000007 |
| Pooja      | Jadhav    | pooja@example.com  | 9000000008 |
| Aditya     | More      | aditya@example.com | 9000000009 |
| Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 |
+------------+-----------+--------------------+------------+
10 rows in set (0.00 sec)

--Q5--

mysql> select * from users where city = "Pune";
+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
|  3 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune | ADMIN |         1 |             2 | 2026-12-16 12:43:10 |
|  5 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  8 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
| 11 | Aditya     | More      | aditya@example.com | 9000000009 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
4 rows in set (0.00 sec)

--Q6--

mysql> select * from users where role = "STAFF" AND city = "Pune";+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
|  5 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  8 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
| 11 | Aditya     | More      | aditya@example.com | 9000000009 | Pune | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+------+-------+-----------+---------------+---------------------+
3 rows in set (0.00 sec)

--Q7--

mysql> select * from users where city = "Mumbai" OR city ="Nashik";
+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city   | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
|  4 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai | STAFF |         1 |             3 | 2026-12-16 12:44:15 |
|  6 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik | STAFF |         1 |             4 | 2026-12-16 12:55:46 |
|  7 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
| 12 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+--------+-------+-----------+---------------+---------------------+
4 rows in set (0.00 sec)

--Q8--

mysql> select * from users ORDER BY first_name ASC;
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
| 11 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  9 | Akash      | Kadam     | akash@example.com  | 9000000007 | Nagpur   | STAFF |         1 |             5 | 2026-12-16 12:55:46 |
|  5 | Amit       | Deshmukh  | amit@example.com   | 9000000003 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
|  8 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
| 10 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             6 | 2026-12-16 12:55:46 |
|  4 | Priya      | Sharma    | priya@example.com  | 9000000002 | Mumbai   | STAFF |         1 |             3 | 2026-12-16 12:44:15 |
|  3 | Rahul      | Patil     | rahul@example.com  | 9000000001 | Pune     | ADMIN |         1 |             2 | 2026-12-16 12:43:10 |
|  7 | Rohan      | Shinde    | rohan@example.com  | 9000000005 | Mumbai   | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
| 12 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
|  6 | Sneha      | Joshi     | sneha@example.com  | 9000000004 | Nashik   | STAFF |         1 |             4 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
10 rows in set (0.04 sec)

--Q9--

mysql> select * from users ORDER BY id DESC LIMIT 5;
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
| id | first_name | last_name | email              | phone      | city     | role  | is_active | department_id | created_at          |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
| 12 | Sakshi     | Kulkarni  | sakshi@example.com | 9000000010 | Mumbai   | ADMIN |         1 |             3 | 2026-12-16 12:55:46 |
| 11 | Aditya     | More      | aditya@example.com | 9000000009 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
| 10 | Pooja      | Jadhav    | pooja@example.com  | 9000000008 | Kolhapur | STAFF |         1 |             6 | 2026-12-16 12:55:46 |
|  9 | Akash      | Kadam     | akash@example.com  | 9000000007 | Nagpur   | STAFF |         1 |             5 | 2026-12-16 12:55:46 |
|  8 | Neha       | Pawar     | neha@example.com   | 9000000006 | Pune     | STAFF |         1 |             2 | 2026-12-16 12:55:46 |
+----+------------+-----------+--------------------+------------+----------+-------+-----------+---------------+---------------------+
5 rows in set (0.04 sec)

--Q10--

mysql> select u.first_name,u.last_name,d.department_name from users u JOIN departments  d ON u.department_id = d.department_id;
+------------+-----------+-----------------+
| first_name | last_name | department_name |
+------------+-----------+-----------------+
| Sneha      | Joshi     | Finance         |
| Priya      | Sharma    | HR              |
| Rohan      | Shinde    | HR              |
| Sakshi     | Kulkarni  | HR              |
| Rahul      | Patil     | IT              |
| Amit       | Deshmukh  | IT              |
| Neha       | Pawar     | IT              |
| Aditya     | More      | IT              |
| Akash      | Kadam     | Marketing       |
| Pooja      | Jadhav    | Sales           |
+------------+-----------+-----------------+
10 rows in set (0.00 sec)

--Q11--

mysql> select u.first_name,u.last_name,u.email from users u JOIN departments  d ON u.department_id = d.department_id where department_name = "IT";
+------------+-----------+--------------------+
| first_name | last_name | email              |
+------------+-----------+--------------------+
| Rahul      | Patil     | rahul@example.com  |
| Amit       | Deshmukh  | amit@example.com   |
| Neha       | Pawar     | neha@example.com   |
| Aditya     | More      | aditya@example.com |
+------------+-----------+--------------------+
4 rows in set (0.04 sec)

--Q12--

select u.first_name,u.last_name,d.location from users u JOIN departments  d ON u.department_id = d.department_id where d.location = "Mumbai";
+------------+-----------+----------+
| first_name | last_name | location |
+------------+-----------+----------+
| Priya      | Sharma    | Mumbai   |
| Rohan      | Shinde    | Mumbai   |
| Sakshi     | Kulkarni  | Mumbai   |
+------------+-----------+----------+
3 rows in set (0.00 sec)

--Q13--

mysql> select u.first_name,u.last_name,d.department_name from users u JOIN departments d ON u.department_id = d.department_id where u.role = "ADMIN";
+------------+-----------+-----------------+
| first_name | last_name | department_name |
+------------+-----------+-----------------+
| Rohan      | Shinde    | HR              |
| Sakshi     | Kulkarni  | HR              |
| Rahul      | Patil     | IT              |
+------------+-----------+-----------------+
3 rows in set (0.00 sec)

--Q14--

mysql> select u.first_name,u.last_name,u.city,d.department_name from users u JOIN departments d ON u.department_id = d.department_id where u.city = "Pune";
+------------+-----------+------+-----------------+
| first_name | last_name | city | department_name |
+------------+-----------+------+-----------------+
| Rahul      | Patil     | Pune | IT              |
| Amit       | Deshmukh  | Pune | IT              |
| Neha       | Pawar     | Pune | IT              |
| Aditya     | More      | Pune | IT              |
+------------+-----------+------+-----------------+
4 rows in set (0.00 sec)

--Q15--

mysql> select u.first_name,u.last_name,d.department_name from users u JOIN departments d ON u.department_id = d.department_id ORDER BY d.department_name ASC;
+------------+-----------+-----------------+
| first_name | last_name | department_name |
+------------+-----------+-----------------+
| Sneha      | Joshi     | Finance         |
| Priya      | Sharma    | HR              |
| Rohan      | Shinde    | HR              |
| Sakshi     | Kulkarni  | HR              |
| Rahul      | Patil     | IT              |
| Amit       | Deshmukh  | IT              |
| Neha       | Pawar     | IT              |
| Aditya     | More      | IT              |
| Akash      | Kadam     | Marketing       |
| Pooja      | Jadhav    | Sales           |
+------------+-----------+-----------------+
10 rows in set (0.00 sec)

