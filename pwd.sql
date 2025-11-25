-- USER() 查询用户
-- 可以查看登录到mysql的有哪些用户，以及登录ip
SELECT USER() FROM DUAL;
-- DATABASE() 数据库名称
SELECT DATABASE();
-- MD5(str) 为字符串算出一个 MD5 32的字符串， (用户密码)加密
SELECT MD5('oioio') FROM DUAL;
SELECT LENGTH(MD5('oioio')) FROM DUAL;
-- 演示用户表 ，存放密码时，是md5
CREATE TABLE users(
    id INT,
    NAME VARCHAR(32) NOT NULL DEFAULT '',
    pwd CHAR(32) NOT NULL DEFAULT ''
);
INSERT INTO users VALUES(100, '崴比巴步', MD5('oioi'));
SELECT * FROM users;
SELECT * FROM users WHERE `NAME` = '崴比巴步' AND pwd = MD5('oioi');
-- PASSWORD(str)
SELECT PASSWORD('oioi') FROM DUAL;/*mysql8.0之后取消了该函数*/
-- SELECT * FROM mysql.user \G 从原文密码str 计算并返回密码字符串 
SELECT * FROM mysql.user;
SELECT * FROM mysql.user \G;/*垂直显示*/