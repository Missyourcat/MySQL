#演示数据库操作
#创建一个名称为mysql_db_01的数据库
CREATE DATABASE mysql_db_01
#创建一个使用utf8字符集的mysql_db_02数据库
CREATE DATABASE mysql_db_02 CHARACTER SET utf8
#创建一个使用utf8字符集，并带校对规则的mysql_db_03数据库
CREATE DATABASE mysql_db_03 CHARACTER SET utf8mb3 COLLATE utf8mb3_bin
#删除数据库
DROP DATABASE mysql_db_03