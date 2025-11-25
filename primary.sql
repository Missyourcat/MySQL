CREATE TABLE t17(
        id INT PRIMARY KEY,/*表示id列为主键*/
        `name` VARCHAR(32),
        email VARCHAR(32)
        );
-- 主键列的值不可以重复
INSERT INTO t17 
        VALUES(1, 'jack', 'jack@sohu.com'), (2, 'tom', 'tom@qq.com');
SELECT * FROM t17;
-- 主键使用细节
-- primary key 不能重复而且不能为null。
INSERT INTO t17 VALUES(NULL, 'ok', 'oik@qq.com');
-- 一张表最多只能有一个主键，但可以是复合主键
CREATE TABLE t18(
        id INT PRIMARY KEY, /*表示id列为主键*/
        `name` VARCHAR(32) PRIMARY KEY, /*错误的*/
        email VARCHAR(32)
        );
CREATE TABLE t18( /*表示id和name作为复合主键*/
        id INT, 
        `name` VARCHAR(32) , 
        email VARCHAR(32),
        PRIMARY KEy(id, `name`)
        );
INSERT INTO t18 VALUES(1, 'ok', 'oik@qq.com');
SELECT * FROM t18;
INSERT INTO t18 VALUES(1, 'oi', 'oi@qq.com');
INSERT INTO t18 VALUES(1, 'ok', 'oik@qq.com');--违反了复合主键
-- 主键的指定方式有两种
-- 直接在字段名后指定：字段名 primary key
CREATE TABLE t19( /*表示id和name作为复合主键*/
        id INT, 
        `name` VARCHAR(32) PRIMARY KEY, 
        email VARCHAR(32)
        );
-- 在表定义最后写 primary key(列名)；
CREATE TABLE t20( /*表示id和name作为复合主键*/
        id INT, 
        `name` VARCHAR(32) , 
        email VARCHAR(32),
        PRIMARY KEy(`name`)
        );
-- 使用desc 表名，可以看到primary key的情况
DESC t20;
DESC t18;
-- 在实际开发中，每个表往往都会设计一个主键