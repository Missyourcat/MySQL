-- 7.根据:emp员工表 ，dept部门表,工资 = 薪金 + 佣金 写出正确SQL
SELECT * FROM emp;
-- (1) 列出至少有一个员工的所有部门。
SELECT DISTINCT dname FROM emp, dept
        WHERE emp.deptno = dept.deptno;
SELECT DISTINCT dname FROM emp
            LEFT JOIN dept
            ON emp.deptno = dept.deptno;

-- (2) 列出薪金比 “SMITH” 多的所有员工。
SELECT ename, emp.sal 
        FROM (SELECT sal FROM emp
                    WHERE ename = 'SMITH') tmp, emp
        WHERE emp.sal > tmp.sal ;        
-- (3) 列出受雇日期晚于其直接上级的所有员工。
SELECT ename, emp.hiredate, mgr_h.hiredate
        FROM emp, (SELECT empno, hiredate
                        FROM emp) mgr_h
        WHERE emp.mgr = mgr_h.empno AND emp.hiredate > mgr_h.hiredate;  
SELECT worker.ename, worker.hiredate, leader.ename, leader.hiredate
        FROM emp worker, emp leader
        WHERE worker.mgr = leader.empno AND worker.hiredate > leader.hiredate;  
-- (4) 列出部门名称和这些部门的员工信息，同时列出那些没有员工的部门。
SELECT dname, ename
        FROM dept LEFT JOIN emp
                ON dept.deptno = emp.deptno;
-- (5) 列出所有 “CLERK”（办事员）的姓名及其部门名称。
SELECT dname, ename, job
        FROM dept RIGHT JOIN emp
                ON dept.deptno = emp.deptno
        WHERE job = 'CLERK';
-- (6) 列出最低薪金大于1500的各种工作。
SELECT job, MIN(sal)
        FROM emp
        GROUP BY job
        HAVING MIN(sal) > 1500;

-- (7) 列出在部门 “SALES”（销售部）工作的员工的姓名。

SELECT ename, dname,job 
        FROM emp LEFT JOIN dept
                ON emp.deptno = dept.deptno
        WHERE dname = 'SALES';
-- (8) 列出薪金高于公司平均薪金的所有员工。
SELECT ename, sal
        FROM emp
        WHERE sal > (SELECT AVG(sal) FROM emp) ;
-- (9) 列出与 “SCOTT” 从事相同工作的所有员工。
SELECT ename FROM emp
        WHERE job = (SELECT job FROM emp WHERE ename = 'SCOTT') AND ename <> "SCOTT";
-- (10) 列出薪金高于在部门30工作的所有员工的薪金的员工姓名和薪金。
SELECT ename, sal
        FROM emp
        WHERE sal > (SELECT MAX(sal) FROM emp WHERE deptno = 30);
-- (11) 列出在每个部门工作的员工数量、平均工资和平均服务期限。
SELECT COUNT(*), AVG(sal), AVG(DATEDIFF(NOW(), hiredate)) / 365 
        FROM emp
        GROUP BY deptno;
-- (12) 列出所有员工的姓名、部门名称和工资。
SELECT ename, dname, sal
        FROM emp LEFT JOIN dept
        ON emp.deptno = dept.deptno;
-- (13) 列出所有部门的详细信息和部门人数。
SELECT dept.*,count_preson
        FROM dept, (
            SELECT COUNT(*) AS 'count_preson', deptno FROM emp GROUP BY deptno
        ) tmp
        WHERE dept.deptno = tmp.deptno;
       
-- (14) 列出各种工作的最低工资。
SELECT job, MIN(sal+ IF(comm IS NULL, 0, comm)) FROM emp
        GROUP BY job;
-- (15) 列出MANAGER（经理）的最低薪金。
SELECT MIN(sal) FROM emp
        WHERE job = 'MANAGER';
-- (16) 列出所有员工的年薪，按年薪从低到高排序。
SELECT ename, (sal + IF(comm IS NULL, 0, comm)) * 12 AS 'xz' FROM emp
        ORDER BY xz ASC;