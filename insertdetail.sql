##说明 insert 语句的细节
-- 1. 插入的数据应与字段的数据类型相同
-- 例如：把'abc'添加到int类型会错误
INSERT INTO `goods`(id, goods_name, price)
VALUES('abc', '华为手机', 2000);
-- 2. 数据的长度应在列的规定范围内。
-- 例如：不能将一个长度为80的字符串加入到长度为40的列中。
INSERT INTO `goods`(id, goods_name, price)
VALUES(11, '华为手机华为手机华为手机华为手机华为手机华为', 2000);
-- 3. 在values中列出的数据位置必须与被加入的列的排列位置相对应。
INSERT INTO `goods`(id, goods_name, price)
VALUES('abc', 10, 2000);
-- 4. 字符和日期型数据应包含在单引号中。
INSERT INTO `goods`(id, goods_name, price)
VALUES(12, vovo, 2000);
-- 5. 列可以插入空值[前提是该字段允许为空]，insert into table valu(null)。
INSERT INTO `goods`(id, goods_name, price)
VALUES(13, 'vovo', NULL);
SELECT * FROM goods;
-- 6. insert into tab_name(列名..) values(),(),() 形式可以添加多条记录。
INSERT INTO `goods`(id, goods_name, price)
VALUES(13, '小米', 2500), (14, '三星', 3000);
SELECT * FROM goods;
-- 7. 如果是给表中的所有字段添加数据，可以不写前面的字段名称。
INSERT INTO `goods`
VALUES( '小米', 3500);
-- 8. 默认值的使用，当不给某个字段值时，如果有默认值就会添加，否则报错。
-- 如果某个列 没有指定not null,那么当添加数据时，没有给定值，则会默认给null

CREATE TABLE `goods`(
    id INT,
    goods_name VARCHAR(10),
    price DOUBLE NOT NULL DEFAULT 100
);