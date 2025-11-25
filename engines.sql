-- 查看所有的存储引擎
SHOW ENGINES;
-- innodb存储引擎
-- 支持事务、外键、行级锁
-- myisam存储引擎
CREATE TABLE t29(
        id INT,
        `name` VARCHAR(32)
)ENGINE MYISAM;
-- 添加速度快、不支持外键和事务、支持表级锁
START TRANSACTION;
SAVEPOINT t1

INSERT INTO t29 VALUES(1, 'jack');
SELECT * FROM t29;
ROLLBACK TO t1

-- memory 存储引擎
-- 数据存储在内存中、执行速度很快（没有IO读写）、默认支持索引（hash）
CREATE TABLE t30(
        id INT,
        `name` VARCHAR(32)
)ENGINE MEMORY;
INSERT INTO t30 VALUES(1, 'jack'), 
        (2, 'tom'),
        (3,'ok');
SELECT * FROM t30;
-- 修改存储引擎
ALTER TABLE `t30` ENGINE = INNODB;