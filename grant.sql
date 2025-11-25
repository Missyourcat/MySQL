-- Active: 1761653851191@@127.0.0.1@3306@testdb
-- 创建一个用户（你的名字，拼音），密码为 123，且只允许从本地登录，不允许远程登录。
CREATE USER 'robot_02'@'localhost' IDENTIFIED BY '123';
-- 创建库和表 testdb 下的 news 表，要求：使用 root 用户创建。
CREATE DATABASE testdb;
USE testdb;
CREATE TABLE news(
        id iNT,
        content VARCHAR(32)
);
INSERT INTO news VALUES(100, '北京新闻');
SELECT * FROM news;
-- 给用户分配查看 news 表和添加数据的权限。
GRANT SELECT, INSERT
        ON testdb.news
        TO 'robot_02'@'localhost';
UPDATE news SET content = '成都新闻'
        WHERE id = 100; -- 用robot2运行错误，无权限
-- 增加权限
GRANT UPDATE
        ON testdb.news
        TO 'robot_02'@'localhost';

-- 修改密码为 abc，要求：使用 root 用户完成。
ALTER USER 'robot_02'@'localhost' IDENTIFIED WITH mysql_native_password BY 'abc';
-- 回收权限
REVOKE SELECT, UPDATE, INSERT ON testdb.news FROM 'robot_02'@'localhost';
REVOKE ALL ON testdb.news FROM 'robot_02'@'localhost';

-- 权限生效指令（低版本）
FLUSH PRIVILEGES;
-- 使用 root 用户删除你的用户。
DROP USER 'robot_02'@'localhost';