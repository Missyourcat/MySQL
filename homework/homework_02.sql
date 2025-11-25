-- Active: 1761653851191@@127.0.0.1@3306@mysql_db_02
-- 2. 写出查看 DEPT 表和 EMP 表的结构的 SQL 语句
DESC dept;
DESC emp;
-- 3. 使用简单查询语句完成：
-- (1) 显示所有部门名称。
SELECT dname FROM dept;
-- (2) 显示所有雇员姓名及其全年收入（12月：工资 + 补助），并指定列别名“年收入”。
SELECT ename, (sal + IF(comm IS NULL, 0, comm)) * 12 AS '年收入' FROM emp;
SELECT ename, (sal + IFNULL(comm, 0)) * 12 AS '年收入' FROM emp;
-- 4. 限制查询数据。
-- (1) 显示工资超过 2850 的雇员姓名和工资。
SELECT ename, sal FROM emp
        WHERE sal > 2850;
-- (2) 显示工资不在 1500 到 2850 之间的所有雇员姓名及工资。
SELECT ename, sal FROM emp
        WHERE sal NOT BETWEEN 1500 AND 2850; 
SELECT ename, sal FROM emp
        WHERE NOT (sal >= 1500 AND sal <=2850);
SELECT ename, sal FROM emp
        WHERE sal < 1500 OR sal > 2850;
-- (3) 显示编号为 7566 的雇员姓名及所在部门编号。
SELECT ename, deptno FROM emp
        WHERE empno = 7566;
-- (4) 显示部门 10 和 30 中工资超过 1500 的雇员姓名及工资。
SELECT ename, sal, deptno FROM emp
        WHERE sal > 1500 AND (deptno = 10 OR deptno = 20);
-- (5) 显示无管理者的雇员姓名及岗位。
SELECT ename, job FROM emp
        WHERE mgr IS NULL;
SELECT * FROM emp;

-- 5. 排序数据。
-- (1) 显示在 1991 年 2 月 1 日到 1991 年 5 月 1 日之间雇用的雇员姓名、岗位及雇佣日期，并以雇佣日期进行排序。
SELECT ename, job, hiredate FROM emp
        WHERE hiredate BETWEEN '1991-2-1' AND '1991-5-1'
        ORDER BY hiredate ASC;
-- (2) 显示获得补助的所有雇员姓名、工资及补助，并以工资降序排序。
SELECT ename, sal, comm FROM emp
        WHERE comm IS NOT NULL AND comm <> 0
        ORDER BY sal DESC;