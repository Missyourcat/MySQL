-- 查询与smith的部门和岗位完全相同的所有雇员(不含smith本人)
-- (字段1，字段2 ...) = (select 字段1， 字段2 from ...)

SELECT ename, deptno, job
        FROM emp
        WHERE (deptno, job) = (
                SELECT deptno, job
                FROM emp
                WHERE ename = 'SMITH'
        ) AND ename != 'SMITH'
;
SELECT ename, deptno, job
        FROM emp
        WHERE (deptno, job) = (
                SELECT deptno, job
                FROM emp
                WHERE ename = 'ALLEN'
        ) AND ename != 'ALLEN'
;
SELECT * FROM student;
-- 查询 和 崴比巴步5成绩完全相同的学生
SELECT * 
        FROM student
        WHERE (chinese, english, math) = (
                SELECT chinese, english, math
                FROM student
                WHERE `NAME` = '崴比巴步5'
        ) 
;