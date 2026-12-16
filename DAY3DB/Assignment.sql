use mern_web_db;
show tables;
show DATABASES;
-- Q1. Create a database named mern_web_db and select it for further operations.
-- Create the following two tables:
create table departments(depid int primary key AUTO_INCREMENT, depname varchar(50) unique not null, loc varchar(50) not null);
 create table users( id int primary key auto_increment,
  first_name varchar(50) not null,
   last_name varchar(50) not null, 
   email varchar(100) unique not null, 
   phone varchar(15), city varchar(50), 
   role enum('admin','staff') default 'staff', 
   is_active boolean default true, depid int, foreign key(depid) references departments(depid),
    created_at timestamp default current_timestamp);
    
-- Q2. Insert the following records into both tables using multiple-row INSERT statements
 insert into departments(depname, loc) values('HR','Mumbai');
 insert into departments(depname, loc) values('Fiance','Nashik');
 insert into departments(depname, loc) values('marketing','Nagpur');
 insert into departments(depname, loc) values('marketing','Nagpur');
 insert into departments(depname, loc) values('sales','kolhapur');
SELECT * from departments;
--
insert into users(first_name, last_name, email, phone, city, role, depid) values('Rahul','Patil', 'rahul@ex.com','90009000000001','Pune','admin', 1);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Priya','Sharma', 'priya@example.com','9000000002','Mumbai','staff',2);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Amit',' Deshmukh', 'amit@example.com','9000000003','pune','staff',1);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Sneha','Joshi', ' sneha@example.com','9000000004',' Nashik','staff',3);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Rohan','Shinde', ' rohan@example.com','9000000005',' Mumbai','ADMIN',2);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Neha','Pawar', ' neha@example.com','9000000006','pune','STAFF',1);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Akash',' Kadam', 'aksh@example.com','9000000007','Nagpur','STAFF',4);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Pooja','Jadhav', 'pooja@example.com','9000000008','Kolhapur','STAFF',5);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Aditya',' More', 'aditya@example.com','9000000009','pune','STAFF',1);
insert into users(first_name, last_name, email, phone, city, role, depid) values('Sakshi',' Kulkarni', 'sakshi@example.com','9000000010','Mumbai','admin',2);
SELECT * from users;

-- Q3. Display all records from both the users and departments tables.
 select * from departments natural join users;

-- Q4. Display only the first name, last name, email and phone number of all users.
select first_name, last_name, email, phone from users;


-- Q5.Display all users belonging to Pune.
SELECT * from users WHERE city='pune';

--  Q6.Display all active STAFF members belonging to Pune.
select *from users where is_active=true AND city='pune';

-- Q7. Display all users belonging to either Mumbai or Nashik.
select * from users where city in('Mumbai',' Nashik');

-- Q8. Display all users in ascending order of their first name.
SELECT * from users ORDER BY first_name;

-- Q9. Display the five most recently added users based on their ID.
select * from users ORDER BY id desc limit 5;

-- Q10. Display the first name, last name and department name of all users along with their respective
-- departments.
select first_name, last_name, depname from departments natural join users;

-- Q11. Display the first name, last name and email of all users working in the IT department.
select first_name, last_name , email from departments natural join users where depname='IT';

--  Q12. Display the first name, last name and department location of all users working in departments located in
-- Mumbai.
select * from departments;
select first_name, last_name, loc from users NATURAL JOIN departments WHERE loc='Mumbai';

-- Q13. Display the first name, last name and department name of all users having the ADMIN role along with
-- their respective departments.
select first_name , last_name , depname from users natural join departments where role='admin';

-- Q14. Display the first name, last name, user city and department name of all users belonging to Pune.
select first_name, last_name, city , depname from users natural join departments where city='pune';

-- 15. Display all users along with their department names, sorted alphabetically by department name.
select first_name , last_name , depname from users natural join departments order by depname asc;