-- 如果不开启事务，默认情况下，dml操作是自动提交，不能回滚
INSERT INTO t27 VALUES(300, 'mi'); -- 自动提交commit
SELECT * FROM t27;
ROLLBACK 
-- 如果开始一个事务，没有创建保存点，可以执行ROLLBACK
-- 默认就是回退到事务开始的状态

START TRANSACTION

INSERT INTO t27 VALUES(400, 'jing');
INSERT INTO t27 VALUES(500, 'smith');

ROLLBACK
-- 在没有提交时，可以创建多个保存点，在提交前可以回退到保存点
-- mysql事务机制需要innodb的存储引擎 Myisam不生效
-- 开始事务的两种方式
/*
START TRANSACTION SET AUTOCOMMIT = OFF
*/