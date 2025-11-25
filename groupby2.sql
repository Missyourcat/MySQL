-- 显示每种岗位的雇员总数、平均工资
SELECT COUNT(*), AVG(sal), job FROM emp
        GROUP BY job;
-- 显示雇员总数，以及获得补助的雇员数
SELECT COUNT(*), COUNT(comm) FROM emp; 
-- 统计没有获得补助的雇员数
SELECT COUNT(*), COUNT(IF(comm IS NULL, 1, NULL)) FROM emp;
SELECT COUNT(*), COUNT(*) - COUNT(comm) FROM emp;
-- 显示管理者的总人数
SELECT COUNT(DISTINCT mgr) FROM emp;
-- 显示雇员工资的最大差额
SELECT MAX(sal) - MIN(sal) FROM emp;
-- 请统计各个部门的平均工资avg
-- 并且是大于1000的 having，按照平均工资从高到低排序，order by
-- 取出前两行记录 limit
SELECT deptno, AVG(sal) AS avg_sal
        FROM emp
        GROUP BY deptno
        HAVING avg_sal > 1000
        ORDER BY avg_sal DESC
        LIMIT 0, 2;
