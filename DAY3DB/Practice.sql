SHOW DATABASES;
CREATE DATABASE Classwork_db;
use Classwork_db;
show tables;
SELECT *FROM books;
SELECT USER();
CREATE TABLE STUDENT(STDID INT PRIMARY KEY AUTO_INCREMENT, STUDENTNAME VARCHAR(20));
INSERT INTO STUDENT (STUDENTNAME)VALUES('XYZ');
INSERT INTO STUDENT (STUDENTNAME)VALUES('pqr');
INSERT INTO STUDENT (STUDENTNAME)VALUES('nqr');
DESC STUDENT;
DROP TABLE STUDENT;
SELECT * FROM dept;
SELECT * FROM STUDENT;
SELECT * FROM emp;
select empno, ename, sal from emp;
-- computed columns
-- display empno, ename, sal and tax(10% of salary)
select empno, ename, sal, sal*0.1 as Tax from emp;
-- ORDER BY

select *from emp limit 3,5;
select * from emp order by sal desc;
select max(sal) from emp;
-- display first highest salary
select * from emp order by sal desc limit 1;
select *from emp where sal=(select max(sal) from emp);
-- display second highest salary
select * from emp order by sal desc limit 1,1;
select * from emp where sal= ( select sal from emp order by sal desc limit 1,1);
-- join
-- display empno,ename,sal,job,dname,dloc
select e.empno, e.ename, e.sal, e.job, d.dname, d.loc from emp e inner join dept d on e.deptno=e.deptno;
-- Display employee name, department name and salary in descending order of salary.
select ename, dname, sal from emp natural join dept order by sal desc;
-- Display the department name and average salary of each department.
select dname, avg(sal) from emp natural join dept group by dname;
--	Display employees who earn more than the average salary of the RESEARCH department.
select * from emp where sal>(select avg(sal) from emp natural join dept where dname='RESEARCH');
-- Display department names having more than 3 employees.
select dname, count(empno) from dept  natural join emp group by dname having count(empno)>3;
-- Display employee name, manager name and department name.
