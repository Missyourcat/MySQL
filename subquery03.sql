-- 查找每个部门工资高于本部门平均工资的人的资料
SELECT ename, sal, temp.avg_sal, emp.deptno
        FROM emp, (
            SELECT  deptno, AVG(sal) AS avg_sal
                    FROM emp
                    GROUP BY deptno
        ) temp 
        WHERE emp.deptno = temp.deptno
        AND emp.sal > temp.avg_sal
;
-- 查找每个部门工资最高的人的资料
SELECT ename, sal, temp.max_sal, emp.deptno
        FROm emp, (
            SELECT deptno, MAX(sal) AS 'max_sal'
                    FROM emp
                    GROUP BY deptno
        ) temp
        WHERE emp.deptno = temp.deptno
        AND emp.sal = temp.max_sal
;
-- 查询每个部门的信息(部门号，编号，地址)和人员数量
SELECT dept.deptno, dname, loc, count_ename
        FROM dept, (
            SELECT deptno, COUNT(ename) AS 'count_ename'
                    FROM emp
                    GROUP BY deptno
        ) temp 
        WHERE dept.deptno = temp.deptno          
;

SELECT temp.* /* 表.* 表示将该表所有列都显示出来,可以简化sql语句 */, dname, loc
        FROM dept, (
            SELECT deptno, COUNT(ename) AS 'count_ename'
                    FROM emp
                    GROUP BY deptno
        ) temp 
        WHERE dept.deptno = temp.deptno          
;