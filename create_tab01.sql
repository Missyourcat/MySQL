#指令创建表
#根据需保存的数据创建相应的列，并根据数据的类型定义相应的列类
USE mysql_db_02;
CREATE TABLE `user`
(
	id INT,
	`name` VARCHAR(255),
	`password` VARCHAR(255),
	`birthday` DATE
	
)CHARACTER SET utf8mb3 COLLATE utf8mb3_bin ENGINE INNODB;