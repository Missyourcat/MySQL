CREATE USER jack;
SELECT `host`, `user` FROM mysql.user;
-- 不指定host 则为%，%表示所有IP都有连接权限
CREATE USER 'smith'@'192.168.1.%';
-- 删除用户时，如果host不是%，则需要明确指出'用户'@'host值'
DROP USER jack;
DROP USER 'smith'@'192.168.1.%';
