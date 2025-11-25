#char(4) 和 varchar(4) 4表示的是字符，而不是字节
CREATE TABLE v_detail(
	`name` CHAR(4)
);
INSERT INTO v_detail VALUES('abcd');
INSERT INTO v_detail VALUES('葳蕤糓鍀');
# 不区分字符是汉字还是字母
SELECT * FROM v_detail;

CREATE TABLE v_c_detail(
	`name` VARCHAR(4)
);
INSERT INTO v_c_detail VALUES('abc');
INSERT INTO v_c_detail VALUES('葳蕤糓');
SELECT * FROM v_c_detail;
# char是定长（固定大小）
# varchar 是变长，按照实际占用空间来分配，同时还需占用1-3个字节来记录存放长度
# L(实际数据大小)+（1-3）字节
# 查询速度char>varchar

# 如果varchar不够用，可以考虑使用mediumtext 或者longtext
# 简单点，直接使用text
CREATE TABLE text_table(
	content1 TEXT,
	content2 MEDIUMTEXT,
	content3 LONGTEXT
);	
INSERT INTO text_table VALUES('非常古德','歪瑞的古德001','非常歪瑞古德002~')
SELECT * FROM text_table