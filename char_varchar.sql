#CHAR(size) -- 固定长度字符串 最大255字符
#VARCHAR(size) -- 可变字长 最大65532字节【utf8编码最大21844字符 1-3个字符用于记录大小】
#utf8 varchar size = (65535 - 3) / 3 = 21844
#gbk varchar size = (65535 - 3) / 2 = 32766
CREATE TABLE char_table(
	`name` CHAR(255)
);
CREATE TABLE varchar_table(
	`name` VARCHAR(32766)
) CHARSET gbk;