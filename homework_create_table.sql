CREATE TABLE `emp`(
	Id INT,
	`name` VARCHAR(4),
	`sex` CHAR(1),
	brithday DATE,
	entry_date DATETIME,
	job VARCHAR(32),
	Salary FLOAT,
	`resume` TEXT
)CHARSET utf8mb3 COLLATE utf8mb3_bin ENGINE INNODB;
INSERT INTO `emp` 
	VALUES(100, '妇科大夫', '男', '2000-11-11', '2010-11-10 11:11:11', '巡山', 3000.05, '歪比巴伯 外币外币');
SELECT * FROM `emp`;