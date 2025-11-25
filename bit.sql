#1.bit(m) m在1~64
#2.添加数据 范围 m = 8 表示一个字节 0~255
#3.显示按照位的方式
CREATE TABLE bit_table (num BIT(8));
INSERT INTO bit_table VALUES(1);
INSERT INTO bit_table VALUES(3);
SELECT * FROM bit_table;
INSERT INTO bit_table VALUES(255);
SELECT * FROM bit_table;
SELECT * FROM bit_table WHERE num = 1;
