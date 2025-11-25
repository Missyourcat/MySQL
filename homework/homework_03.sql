-- 6. 根据：emp员工表 写出正确SQL homework03.sql
SELECT * FROM emp;
-- (1) 选择部门30中的所有员工。
SELECT ename, deptno FROM emp
        WHERE deptno = 30;
-- (2) 列出所有办事员（CLERK）的姓名、编号和部门编号。
SELECT ename, empno, deptno FROM emp
        WHERE job = 'CLERK';
-- (3) 找出佣金高于薪金的员工。
SELECT ename, job FROM emp
        WHERE sal < comm;
SELECT ename, job FROM emp
        WHERE sal < IFNULL(comm, 0);
-- (4) 找出佣金高于薪金60%的员工。
SELECT ename, job, sal, comm FROM emp
        WHERE sal* 0.6 > comm ;
-- (5) 找出部门10中所有经理（MANAGER）和部门20中所有办事员（CLERK）的详细资料。
SELECT * FROM emp
        WHERE (job = 'MANAGER' AND deptno = 10) OR (job = 'CLERK' AND deptno = 20);
-- (6) 找出部门10中所有经理（MANAGER）、部门20中所有办事员（CLERK），
-- 还有既不是经理又不是办事员但其薪金大于或等于2000的所有员工的详细资料。
SELECT * FROM emp
        WHERE (job = 'MANAGER' AND deptno = 10) OR (job = 'CLERK' AND deptno = 20) OR (sal >= 2000 AND job != 'CLERK' AND job != 'MANAGER');
-- (7) 找出收取佣金的员工的不同工作。
SELECT DISTINCT  job FROM emp
        WHERE comm IS NOT NULL;
-- (8) 找出不收取佣金或收取的佣金低于100的员工。
SELECT * FROM emp
        WHERE comm IS NULL OR comm <100;
-- (9) 找出各月倒数第3天受雇的所有员工。
SELECT * FROM emp
        WHERE LAST_DAY(hiredate) - hiredate = 2;


-- (10) 找出早于12年前受雇的员工。
SELECT * FROm emp
        WHERE YEAR(hiredate) < YEAR(NOW()) - 33;
SELECT * FROm emp
        WHERE DATE_ADD(hiredate, INTERVAL 33 YEAR) < NOW();
-- (11) 以首字母小写的方式显示所有员工的姓名。
SELECT CONCAT(LCASE(SUBSTRING(ename, 1, 1)), SUBSTRING(ename, 2)) FROM emp;
-- (12) 显示正好为5个字符的员工的姓名。
SELECT ename FROM emp
        WHERE LENGTH(ename) = 5;
-- (13) 显示不带有 "R" 的员工的姓名。
SELECT ename FROM emp
        WHERE INSTR(ename, 'R') = 0;
SELECT ename FROM emp
        WHERE ename NOT LIKE '%R%';
-- (14) 显示所有员工姓名的前三个字符。
SELECT LEFT(ename, 3) FROM emp;
-- (15) 显示所有员工的姓名，用 a 替换所有 "A"。
SELECT REPLACE(ename, 'A', 'a') FROM emp;
-- (16) 显示满10年服务年限的员工的姓名和受雇日期。
SELECT ename, hiredate FROM emp
        WHERE YEAR(NOW()) - YEAR(hiredate) > 33;
SELECT * FROm emp
        WHERE DATE_ADD(hiredate, INTERVAL 33 YEAR) <= NOW();
-- (17) 显示员工的详细资料，按姓名排序。
SELECT * FROM emp
        ORDER BY ename;
-- (18) 显示员工的姓名和受雇日期，根据其服务年限，将最老的员工排在最前面。
SELECT ename, hiredate FROM emp
        ORDER BY hiredate ASC;
-- (19) 显示所有员工的姓名、工作和薪金，按工作降序排序，若工作相同则按薪金排序。
SELECT ename, job, sal FROM emp
        ORDER BY job DESC, sal;
-- (20) 显示所有员工的姓名、加入公司的年份和月份，按受雇日期所在月排序，若月份相同则将最早年份的员工排在最前面。
SELECT ename, YEAR(hiredate) AS 'YEAR_h', MONTH(hiredate) AS 'MONTH_h' FROM emp
        ORDER BY MONTH_h,YEAR_h;
SELECT ename, CONCAT(YEAR(hiredate), '-', MONTH(hiredate))
        FROM emp
        ORDER BY MONTH(hiredate), YEAR(hiredate);
-- (21) 显示在一个月为30天的情况下所有员工的日薪金，忽略余数。
SELECT ename, FORMAT((sal / 30), 2) FROM emp;
SELECT ename, FLOOR((sal / 30), 2) FROM emp;
SELECT ename, ROUND((sal / 30), 2) FROM emp;
-- (22) 找出在（任何年份的）2月受聘的所有员工。
SELECT ename, hiredate FROM emp
        WHERE MONTH(hiredate) = 2;

-- (23) 对于每个员工，显示其加入公司的天数。
SELECT ename, DATEDIFF(NOW(), hiredate) FROM emp;

-- (24) 显示姓名字段的任何位置包含 "A" 的所有员工的姓名。
SELECT ename FROM emp
        WHERE INSTR(ename, 'A') ;
SELECT *
        FROM emp
        WHERE ename LIKE '%A%';
-- (25) 以年月日的方式显示所有员工的服务年限。（大概）
SELECT ename, DATE_ADD(hiredate, INTERVAL 60 YEAR) FROM emp;
SELECT ename, FLOOR(DATEDIFF(NOW(), hiredate) / 365),
        FLOOR((DATEDIFF(NOW(), hiredate) % 365) / 31),
        DATEDIFF(NOW(), hiredate) % 31
        FROM emp;