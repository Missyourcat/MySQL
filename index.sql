CREATE DATABASE tmp;
USE tmp;
CREATE TABLE dept(
        deptno MEDIUMINT UNSIGNED NOT NULL DEFAULT 0,
        dname VARCHAR(20) NOT NULL DEFAULT '',
        loc VARCHAR(13) NOT NULL DEFAULT ''
);
CREATE TABLE emp(
        empno MEDIUMINT UNSIGNED NOT NULL DEFAULT 0,
        ename VARCHAR(20) NOT NULL DEFAULT '',
        job VARCHAR(9) NOT NULL DEFAULT '',
        mgr MEDIUMINT UNSIGNED NOT NULL DEFAULT 0,
        hiredate DATE NOT NULL,
        sal DECIMAL(7, 2) NOT NULL,
        comm DECIMAL(7, 2) NOT NULL,
        deptno MEDIUMINT UNSIGNED NOT NULL DEFAULT 0
);
CREATE TABLE salgrade(
        grade MEDIUMINT UNSIGNED NOT NULL DEFAULT 0,
        losal DECIMAL(17, 2) NOT NULL,
        hisal DECIMAL(17, 2) NOT NULL
);


# 测试数据
INSERT INTO salgrade VALUES(1, 700, 1200),
        (2, 1201, 1400),
        (3, 1401, 2000),
        (4, 2001, 3000),
        (5, 3001, 9999);

DELIMITER $$
# 创建一个函数，名字rand_string,可以随机返回指定的个数字符串
CREATE FUNCTION rand_string(n INT)
RETURNS VARCHAR(255) -- 返回一个字符串
READS SQL DATA
DETERMINISTIC
BEGIN
# 定义了一个变量 char_str 类型 varchar(100)
# 默认给chars_str 初始值'abcdefghijklmnopqrstuvwxyzABCDEFJHIJKLMNOPQRSTUVWXYZ
    DECLARE chars_str VARCHAR(100) DEFAULT  'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    DECLARE return_str VARCHAR(255) DEFAULT '';
    DECLARE i INT DEFAULT 0;
    WHILE i < n DO
    # concat函数:连接函数
        SET return_str = CONCAT(return_str, SUBSTRING(chars_str, FLOOR(1 + RAND()* 52), 1));
        SET i = i + 1;
    END WHILE;
    RETURN return_str;
END $$
# 自定义函数，返回一个随机部门号
CREATE FUNCTION rand_num()
RETURNS INT(5)
READS SQL DATA
BEGIN
    DECLARE i INT DEFAULT 0;
    SET i = FLOOR(10 + RAND() * 500);
    RETURN i;
END $$
# 创建存储过程，添加雇员
CREATE PROCEDURE insert_emp(IN START INT(10), IN max_num INT(10))
BEGIN
    DECLARE i INT DEFAULT 0;
    SET autocommit = 0; -- 默认不提交sql语句
    REPEAT
        SET i = i + 1;
        # 通过函数随机产生字符串和部门编号，加入emp表
        INSERT INTO emp VALUES ((START + i), rand_string(6), 'SALESMAN', 0001, CURDATE(), 2000, 4000, rand_num()); 
        UNTIL i = max_num END REPEAT;
    COMMIT; -- 提交整体sql语句，提高效率
END $$
# 添加80000000数据
CALL insert_emp(100001, 800000)$$
# 命令结束符，重新设置为；
DELIMITER;
SELECT * FROM emp
        WHERE empno = 123456;
-- 创建索引，在emp表的empno列【索引本身也会占用空间】
CREATE INDEX empno_index ON emp (empno);
SELECT * FROM emp
        WHERE empno = 123456;
-- 创建索引后，之u第创建了索引的列有效
SELECT * FROM emp
        WHERE ename = 'ddgyVl';
CREATE INDEX ename_index ON emp (ename);
-- 代价：磁盘占用、对dml增删改语句的效率有影响