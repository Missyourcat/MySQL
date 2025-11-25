-- Active: 1763915597915@@127.0.0.1@3306
-- 创建用户
CREATE USER 'robot_01'@'localhost' IDENTIFIED BY '123456';
-- 'robot_01'@'localhost'用户名+登录IP
SELECT * FROM mysql.user;
SELECT SHA1('123456');
-- *6BB4837EB74329105EE4568DDA7DC67ED2CA2AD9
SELECT `Host`, `user`, authentication_string FROM mysql.user;

ALTER USER 'robot_01'@'localhost' IDENTIFIED WITH mysql_native_password BY 'abcdef';