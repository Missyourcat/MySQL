/*
• 商店售货系统设计案例【先练，再评 10min】

现有一个商店的数据库 shop_db，记录客户及其购物情况，由下面三个表组成：

商品 goods（商品号 goods_id，商品名 goods_name，单价 unitprice，商品类别 category，供应商 provider）
客户 customer（客户号 customer_id，姓名 name，住址 address，电邮 email，性别 sex，身份证 card_id）
购买 purchase（购买订单号 order_id，客户号 customer_id，商品号 goods_id，购买数量 nums）
要求：

建表，在定义中要求声明【进行合理设计】： 
(1) 每个表的主外键； 
(2) 客户的姓名不能为空值； 
(3) 电邮不能够重复； 
(4) 客户的性别‘男’/‘女’ check 枚举；
 (5) 单价 unitprice 在 1.0 - 9999.99 之间 check。
*/

CREATE DATABASE shop_db;
USE shop_db;
CREATE TABLE goods(
        goods_id INT,
        goods_name VARCHAR(32) NOT NULL DEFAULT '',
        -- unitprice DOUBLE CHECK (unitprice BETWEEN 1.0 AND 9999.99),
        unitprice DECIMAL(10, 2) NOT NULL DEFAULT 0
                CHECK (unitprice >= 1.0 AND unitprice <=9999.99),
        -- category VARCHAR(32),
        category INT NOT NULL DEFAULT 0,
        -- `provider` VARCHAR(32),
        `provider` VARCHAR(64) NOT NULL DEFAULT '',
        PRIMARY KEY(goods_id)
);
CREATE TABLE customer(
        customer_id INT,
        `name` VARCHAR(32) NOT NULL DEFAULT '',
        `address` VARCHAR(100) NOT NULL DEFAULT '',
        -- email VARCHAR(32) UNIQUE,
        email VARCHAR(32) UNIQUE NOT NULL,
        -- sex VARCHAR(4) CHECK (sex IN('男', '女')),
        sex ENUM('男', '女') NOT NULL,
        card_id VARCHAR(32) UNIQUE,
        PRIMARY KEY(customer_id)
);
CREATE TABLE purchase(
        -- order_id INT,
        order_id INT UNSIGNED,
        customer_id INT NOT NULL DEFAULT 0,
        goods_id INT  NOT NULL DEFAULT 0,
        nums INT NOT NULL DEFAULT 0,
        PRIMARY KEY(order_id),
        FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
        FOREIGN KEY(goods_id) REFERENCES goods(goods_id)
);
DESC goods;
DESC customer;
DESC purchase;
INSERT INTO goods VALUES(1, '西红柿', 13.2, 001, '东厂');
INSERT INTO customer VALUES(1001, '张三', '最高人民法院', 'wipc@zhangsan.com', '男', 41111111111111202);
INSERT INTO purchase VALUES(2025112001, 1001, 1, 3);
SELECT * FROM goods;
SELECT * FROM customer;
SELECT * FROM purchase;
DROP TABLE goods;
DROP TABLE customer;
DROP TABLE purchase;