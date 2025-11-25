-- 夺表查询自连接
-- 显示公司员工和他的上级的名字
SELECT * FROM emp;
SELECT worker.ename AS '职员', boss.ename AS '上级名'
        FROM emp worker, emp boss
        WHERE worker.mgr = boss.empno;/*自连接需要起别名*/


