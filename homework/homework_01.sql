-- Active: 1761653851191@@127.0.0.1@3306@mysql_db_02
-- 1. 选择题 homework01.sql
-- (1). 以下哪条语句是错误的？ [D]
-- A. SELECT empno, ename name, sal salary FROM emp;
-- B. SELECT empno, ename name, sal AS salary FROM emp;
-- C. SELECT ename, sal*12 AS "Annual Salary" FROM emp;
-- D. SELECT ename, sal*12 Annual Salary FROM emp;

-- (2). 某用户希望显示补助非空的所有雇员信息，应该使用哪条语句？ [B]
-- A. SELECT ename, sal, comm FROM emp WHERE comm<>null;
-- B. SELECT ename, sal, comm FROM emp WHERE comm IS NOT null;
-- C. SELECT ename, sal, comm FROM emp WHERE comm<>0;

-- (3). 以下哪条语句是错误的？ [C]
-- A. SELECT ename, sal salary FROM emp ORDER BY sal;
-- B. SELECT ename, sal salary FROM emp ORDER BY salary;
-- C. SELECT ename, sal salary FROM emp ORDER BY 3;