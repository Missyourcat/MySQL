-- 单行子查询
-- 显示与SMITH同一部门的所有员工
SELECT deptno
        FROM emp
        WHERE ename = 'SMITH';
SELECT * FROM emp
        WHERE deptno = (
            SELECT deptno
                    FROM emp
                    WHERE ename = 'SMITH'
        );
-- 多行子查询
-- 查询和部门10的工作相同的雇员的
-- 名字、岗位、工资、部门号，但是不含10号部门自己的雇员
SELECT DISTINCT job 
        FROM emp
        WHERE deptno = 10;
SELECT ename, job, sal, deptno 
        FROM emp 
        WHERE job IN (
            SELECT DISTINCT job
                    FROM emp
                    WHERE deptno = 10
        )AND deptno <> 10; /*或者!=，没有==*/
-- 查询essho中价格最高的商品
SELECT * FROM emp;
SELECT deptno, MAX(sal)
        FROM emp
        GROUP BY deptno;
SELECT temp.deptno, empno, ename, sal 
        FROM (
            SELECT deptno, MAX(sal) AS max_sal
            FROM emp
            GROUP BY deptno
        ) temp, emp
        WHERE temp.deptno = emp.deptno
        AND temp.max_sal = emp.sal
        ORDER BY emp.sal;