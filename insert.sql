--创建一张商品表goods(id int, goods_name varchar(10), price double)
--添加两条记录
CREATE TABLE `goods`(
    id INT,
    goods_name VARCHAR(10),
    price DOUBLE
);
--添加数据
INSERT INTO `goods`(id, goods_name, price)
VALUES(10, '华为手机', 2000);
INSERT INTO `goods`(id, goods_name, price)
VALUES(20, '苹果手机', 3000);
SELECT * FROM goods;
DESC employee;
INSERT INTO `employee` VALUES (001, '孙悟空', '202-10-01', '202-10-01 11:11:11', '弼马温', 5000, '无', '无');
SELECT * FROM employee;
INSERT INTO `employee`(id , user_name, brithday , job, salary, resume, image)
VALUES (001, '孙悟空', '202-10-01', '弼马温', 5000, '无', '无');
INSERT INTO `employee` VALUES (002, '小妖精', '202-10-01', '202-10-01 11:11:11', '巡山', 3000, '无', '无');
INSERT INTO `employee` VALUES (003, '老妖精', '202-10-01', '202-10-01 11:11:11', '巡山', 4000, '无', '无');