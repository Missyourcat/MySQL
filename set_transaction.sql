-- 查看当前mysql的隔离级别
SELECT @@transaction_isolation;
-- +-------------------------+
-- | @@transaction_isolation |
-- +-------------------------+
-- | REPEATABLE-READ         |
-- +-------------------------+

-- 设置隔离级别READ UNCOMMITED
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
-- 创建表
CREATE TABLE `account`(
    id INT,
    `name` VARCHAR(32),
    money INT
);
-- 查看系统系统当前隔离级别
SELECT @@GLOBAL.transaction_isolation;
-- 设置系统当前隔离级别
SET GLOBAL TRANSACTION ISOLATION LEVEL [级别];
-- 全局修改，修改my.ini配置文件
-- transaction-isolation = REPEATABLE-READ
-- 需要重启服务