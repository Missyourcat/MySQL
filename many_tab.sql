-- 显示雇员名，雇员工资以及所在部门的名字【笛卡尔集】
SELECT * FROM emp, dept;
/*
默认情况下：两个表查询时，规则
1.从第一张表中取出一行和第二张表的每一行进行组合，返回结果【含有两张表的所有列】
2.一共返回的记录数=第一张表的行数*第二张表的行数
3.这样多表查询默认处理返回的结果，成为笛卡尔集
4.解决多表的关键就是要正确写出过滤条件where
*/
SELECT ename, sal, dname, emp.deptno FROM emp, dept
        WHERE emp.deptno = dept.deptno;/*会有两个表的deptno，应当明确输出那个表的deptno*/
-- 多表查询的条件不能少于 表的个数-1，否则会出现笛卡尔集
-- 显示部门号为10的部门名、员工名和工资
SELECT ename, sal, dname, emp.deptno FROM emp, dept
        WHERE emp.deptno = dept.deptno AND emp.deptno = 10;
-- 显示各个员工的姓名，工资，及其工资的级别
SELECT ename, sal, grade FROM emp, salgrade
        WHERE emp.sal BETWEEN losal AND hisal;
-- 显示雇员名，雇员工资及所在部门的名字，并按部门排序
SELECT ename, grade, dname, emp.deptno FROM emp, dept, salgrade
        WHERE emp.deptno = dept.deptno
        AND emp.sal BETWEEN losal AND hisal
        ORDER BY emp.deptno DESC, grade DESC;
