CREATE TABLE t21(
        id INT UNIQUE,/*表示id是不可以重复的*/
        `name` VARCHAR(32),
        email VARCHAR(32)
);
INSERT INTO t21 VALUES(1, 'jack', 'jack@qq.com');
INSERT INTO t21 VALUES(1, 'tim', 'tim@qq.com');
-- 使用细节
-- 如果没有指定not null， 则unique字段可以有多个null
-- 如果一个列，是unique not null 使用效果类似primary key
INSERT INTO t21 VALUES(NULL, 'jack', 'jack@qq.com');
SELECT * FROM t21;
-- 一张表可以有多个unique
CREATE TABLE t22
(
    id INT UNIQUE,
    `name` VARCHAR(32) UNIQUE,
    email VARCHAR(32)
);
DROP TABLE t22;
DESC t22;