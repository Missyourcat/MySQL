CREATE TABLE t27(
        id INT,
        `name` VARCHAR(32)
);
-- 开始事务
START TRANSACTION

-- 设置保存点
SAVEPOINT a

-- 执行dml操作
INSERT INTO t27 VALUES(100, 'tom');
SELECT * FROM t27;
SAVEPOINT b

INSERT INTO t27 VALUES(200, 'jio');
SELECT * FROM t27;

-- 回退到b
ROLLBACK TO b

-- 回退到a
ROLLBACK TO a

-- 直接回退到事务开始的状态
ROLLBACK

-- commit提交之后所有保存点清空