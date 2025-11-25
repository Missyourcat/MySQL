-- Active: 1761653851191@@127.0.0.1@3306@mysql_db_02
USE mysql_db_02;
CREATE TABLE t26(
        id INT,
        `name` VARCHAR(32)
);
-- 查看索引
SHOW INDEXES FROM t26;
--  添加索引
-- 添加唯一索引
CREATE UNIQUE INDEX id_index ON t26 (id);
-- 添加普通索引方法1
CREATE INDEX id_index ON t26 (id);
--　如何选择
-- 1.如果某列的值，是不会重复的，则优先考虑unique索引，否则使用普通索引
-- 添加普通索引方法2
ALTER TABLE t26 ADD INDEX id_index (id);
CREATE TABLE t26_1(
        id INT,
        `name` VARCHAR(32)
);
-- 添加主键索引
ALTER TABLE t26_1 ADD PRIMARY KEY (id);
SHOW INDEX FROM t26_1;
-- 删除索引
DROP INDEX id_index ON t26;
-- 删除主键索引
ALTER TABLE t26_1 DROP PRIMARY KEY;
-- 修改索引，先删除，再添加索引
-- 查询索引
-- 1.方式
SHOW INDEX FROM t26;
-- 2.方式
SHOW INDEXES FROM t26;
-- 3.方式
SHOW KEYS FROM t26;
-- 4.方式
DESC t26;
CREATE TABLE order_26_1(
        sal_id INT,
        sal_name VARCHAR(32),
        sal_preson VARCHAR(32),
        sal_num INT,
        PRIMARY KEY(sal_id)
);
SHOW INDEXES FROM order_26_1;
CREATE TABLE order_26_2(
        sal_id INT PRIMARY KEY,
        sal_name VARCHAR(32),
        sal_preson VARCHAR(32),
        sal_num INT
);
SHOW INDEXES FROM order_26_2;
CREATE TABLE order_26_3(
        sal_id INT,
        sal_name VARCHAR(32),
        sal_preson VARCHAR(32),
        sal_num INT
);
ALTER TABLE order_26_3 ADD PRIMARY KEY(sal_id);
SHOW INDEXES FROM order_26_3;
CREATE TABLE menu_26_1(
        menu_id INT,
        menu_name VARCHAR(32),
        cooker VARCHAR(32),
        pre_numb VARCHAR(32),
        price DECIMAL(7, 2)
);
ALTER TABLE menu_26_1 ADD PRIMARY KEY(menu_id);
ALTER TABLE menu_26_1 ADD UNIQUE INDEX pre_index(pre_numb);

SHOW INDEXES FROM menu_26_1;
CREATE TABLE menu_26_2(
        menu_id INT,
        menu_name VARCHAR(32),
        cooker VARCHAR(32),
        pre_numb VARCHAR(32),
        price DECIMAL(7, 2)
);
ALTER TABLE menu_26_2 ADD PRIMARY KEY(menu_id);
CREATE UNIQUE INDEX pre_index ON menu_26_2(pre_numb);

SHOW INDEXES FROM menu_26_2;
CREATE TABLE sprotman_26_1(
    id_man INT,
    name_man VARCHAR(32),
    gooder VARCHAR(32),
    PRIMARY KEY(id_man)
);
CREATE TABLE sprotman_26_2(
    id_man INT,
    name_man VARCHAR(32),
    gooder VARCHAR(32),
    PRIMARY KEY(id_man)
);
ALTER TABLE sprotman_26_1 ADD INDEX name_index(name_man);
SHOW INDEXES FROM sprotman_26_1;
CREATE INDEX name_index ON sprotman_26_2(name_man);
SHOW INDEXES FROM sprotman_26_2;
/*
索引细节
1.较频繁的作为查询条件字段应该创建索引
2.唯一性太差的字段不适合单独创建索引，即使频繁作为拆线呢条件
3.更新非常频繁的字段不适合创建索引
4.不会出现在WHERE子句中的字段不该创建索引
*/