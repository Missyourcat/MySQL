CREATE VIEW emp_view01
        AS
        SELECT empno, ename, job, deptno FROM emp;
DESC emp_view01

SELECT * FROM emp_view01;
SELECT empno, job, sal FROM emp_view01;

-- 查看创建视图的指令
SHOW CREATE VIEW emp_view01;
-- 更新视图
ALTER VIEW 视图名 AS SELECT 语句; 
-- 删除
DROP VIEW emp_view01;

-- 修改视图 会影响基表
UPDATE emp_view01
        SET job = 'MANAGER'
        WHERE empno = 7369;
SELECT * FROM emp;
SELECT * FROM emp_view01;

CREATE VIEW emp_view02
        AS
        SELECT empno, ename FROM emp_view01;

SELECT ename, empno, dname, grade, sal 
        FROM emp, dept, salgrade
        WHERE emp.deptno = dept.deptno AND (sal BETWEEN losal AND hisal);

CREATE VIEW emp_view03
        AS
        SELECT ename, empno, dname, grade, sal 
                FROM emp, dept, salgrade
                WHERE emp.deptno = dept.deptno AND (sal BETWEEN losal AND hisal);
SELECT * FROM emp_view03;