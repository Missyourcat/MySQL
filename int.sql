#如果没有指定unsigned，则TINYINT就是有符号的
CREATE TABLE data_type(
	id TINYINT
);#-128~127
CREATE TABLE data_type_unsigned(
	id TINYINT UNSIGNED
);#0~255
INSERT INTO data_type VALUES(-129);#超范围
INSERT INTO data_type VALUES(128);
INSERT INTO data_type VALUES(127);
SELECT * FROM data_type

INSERT INTO data_type_unsigned VALUES(255);
INSERT INTO data_type_unsigned VALUES(0);
SELECT * FROM data_type_unsigned