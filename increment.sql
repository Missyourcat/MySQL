CREATE TABLE t24(
        id INT PRIMARY KEY AUTO_INCREMENT,
        email VARCHAR(32) NOT NULL DEFAULT '',
        `name` VARCHAR(32) NOT NULL DEFAULT ''
);
DESC t24;
INSERT INTO t24 VALUES(NULL, 'tom@qq.com', 'tom');
SELECT * FROM t24;
INSERT INTO t24(email, `name`) VALUES('sal@qq.com', 'sal');
-- 自增长使用细节
-- 一般来说自增长要和primary key 配合使用
-- 自增长也可以单独使用【但是要配合一个unique】
-- 自增长修饰的字段为整数型的（虽然小数也可以但是不常见）
-- 自增长默认从1开始，你也可以通过如下命令修改alter table 表名 auto_ increment = xxx;
 
-- 修改默认的自增长开始值
CREATE TABLE t25(
        id INT PRIMARY KEY AUTO_INCREMENT,
        email VARCHAR(32) NOT NULL DEFAULT '',
        `name` VARCHAR(32) NOT NULL DEFAULT ''
);
INSERT INTO t25 VALUES(NULL, 'tom@qq.com', 'tom');
SELECT * FROM t25;

ALTER TABLE t25 AUTO_INCREMENT = 100;