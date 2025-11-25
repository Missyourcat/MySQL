-- IF(expr1, expr2, expr3)如果expr1为True，则返回expr2 否则返回expr3
SELECT IF(TRUE, '北京', '上海') FROM DUAL;
SELECT IF(FALSE, '北京', '上海') FROM DUAL;
-- IFNULL(expr1, expr2)如果expr1不为空NULL，则返回expr1，否则返回expr2
SELECT IFNULL('javk', 'oi') FROM DUAL;
SELECT IFNULL(NULL, 'oi') FROM DUAL;
-- SELECT CASE WHEN expr1 THEN expr2 WHEN expr3 THEN expr4 ELSE expr5 END;
-- 如果expr1为TRUE,则返回expr2,如果expr2为T，返回expr4,否则返回expr5
SELECT CASE 
        WHEN TRUE THEN 'jack' 
        WHEN FALSE THEN 'tom' 
        ELSE 'mary' END;
-- 1.查询emp 表,如果 comm 是null,则显示0.0
SELECT ename, comm FROM emp;
SELECT ename, IF(comm IS NULL, 0.0, comm) FROM emp;
SELECT ename, IFNULL(comm, 0.0) FROM emp;
-- 2.如果emp 表的 job 是 CLERK 则显示 职员，如果是 MANAGER 则显示经理如果是 SALESMAN 则显示 销售人员，其它正常显示,
SELECT ename, (SELECT CASE 
        WHEN job = 'CLERK' THEN '职员'  
        WHEN job = 'MANAGER' THEN '经理'
        WHEN job = 'SALESMAN' THEN '经理'
        ELSE job END), job
        FROM emp;