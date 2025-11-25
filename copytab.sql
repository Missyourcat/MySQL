-- 为了对某个sql语句进行效率测试，需要海量数据时，可以使用此法为表创建海量数据
CREATE TABLE my_tab01
        (
            id INT,
            `name` VARCHAR(32),
            sal DOUBLE,
            job VARCHAR(32),
            deptno INT
        );
DESC my_tab01;
SELECT * FROM my_tab01;
-- 把emp表的记录复制到my_tab01
INSERT INTO my_tab01
        (id, `name`, sal, job, deptno)
        SELECT empno, ename, sal, job, deptno FROM emp;
-- 自我复制
INSERT INTO my_tab01
        SELECT * FROM my_tab01;
SELECT COUNT(*) FROM my_tab01;
-- 删除掉一张表重复记录
CREATE TABLE my_tab02 LIKE emp;
DESC my_tab02;
INSERT INTO my_tab02
        SELECT * FROM emp;
SELECT * FROM my_tab02;
/* 类似c语言的冒泡排序数据替换部分 */
CREATE TABLE my_tmp LIKE my_tab02;
INSERT INTO my_tmp
        SELECT DISTINCT * FROm my_tab02;
SELECT * FROM my_tmp;
DELETE FROM my_tab02;
INSERT INTO my_tab02 
        SELECT * FROM my_tmp;
DROP TABLE my_tmp;
SELECT * FROM my_tmp;