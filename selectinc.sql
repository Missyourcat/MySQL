SELECT * FROM emp;
SELECT * FROM dept;
SELECT * FROM salgrade;
-- 使用where子句 查找1992.1.1后入职的员工
SELECT * FROM emp
        WHERE hiredate > '1992-01-01';
-- 使用like操作符(模糊查询)
-- %：表示0到多个字符 ， _:表示单个字符
-- 显示首字符为S的员工姓名和工资
SELECT ename, sal FROM emp
        WHERE ename LIKE 'S%';

-- 显示第三个字符为大写O的所有员工的姓名和工资
SELECT ename, sal FROM emp
        WHERE ename LIKE '__O%';
-- 显示没有上级的雇员的情况
SELECT * FROM emp
        WHERE mgr IS NULL;
-- 查询表的结构
DESC emp;

-- 使用order by 子句
-- 按照工资的从低到高的顺序，显示雇员的信息
SELECT * FROM emp
        ORDER BY sal;
-- 按照部门号升序而雇员的工资降序排列，显示雇员信息
SELECT * FROM emp
        ORDER BY deptno, sal DESC;

