CREATE TABLE my_class(
        id INT PRIMARY KEY,
        `name` VARCHAR(32) NOT NULL DEFAULT ''
);
CREATE TABLE my_stu(
        id INT PRIMARY KEY,
        `name` VARCHAR(32) NOT NULL DEFAULT '',
        class_id INt,
        FOREIGN KEY (class_id) REFERENCES my_class(id)
);
INSERT INTO my_class VALUES(100, 'java'), (110,'web');
SELECT * FROM my_class;
INSERT INTO my_stu VALUES(1, 'ton', 100);
INSERT INTO my_stu VALUES(2, 'tim', 110);
INSERT INTO my_stu VALUES(3, 'ok', 300); -- 失败
INSERT INTO my_class VALUES(300, 'php');
SELECT * FROM my_stu;
-- 外键指向的表的字段，要求是primary key 或者是 unique
-- 表的类型是innodb，这样的表才支持外键
-- 外键字段的类型要和主键字段的类型一致（长度可以不同）
-- 外键字段的值，必须在主键字段中出现过，或者为null【前提是外键字段允许为NULL】
INSERT INTO my_stu VALUES(4, 'ok', NULL);
-- 一旦建立主外键的关系，数据不能随意删除
DELETE FROM my_class
        WHERE id = 100;