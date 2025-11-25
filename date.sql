-- 函数	说明

-- CURRENT_DATE()	返回当前日期
SELECT CURRENT_DATE() FROM DUAL;
-- CURRENT_TIME()	返回当前时间
SELECT CURRENT_TIME() FROM DUAL;
-- CURRENT_TIMESTAMP()	返回当前时间戳
SELECT CURRENT_TIMESTAMP() FROM DUAL;



-- 创建测试表 信息表
CREATE TABLE mes(
        id INT,
        content VARCHAR(30),
        send_time DATETIME);
-- 添加一条记录
INSERT INTO mes VALUES(1, '北京新闻', CURRENT_TIMESTAMP());
INSERT INTO mes VALUES(2, '上海新闻', NOW());
SELECT * FROM mes;
-- DATE(datetime)	返回 datetime 的日期部分
-- 显示所有新闻信息，发布日期只显示日期，不用显示时间
SELECT id, content, DATE(send_time) FROM mes;
-- DATE_ADD(date2, INTERVAL d_value d_type)	在 date2 上加上指定的时间间隔（如天、小时等）
-- 请查询30分钟内发布的新闻
SELECT * FROM mes WHERE DATE_ADD(send_time, INTERVAL 30 MINUTE) >= NOW();
-- DATE_SUB(date2, INTERVAL d_value d_type)	在 date2 上减去指定的时间间隔
SELECT * FROM mes WHERE DATE_SUB(NOW(), INTERVAL 30 MINUTE) <= send_time;
SELECT * FROM mes WHERE DATE_SUB(send_time, INTERVAL 8 MINUTE) >= '2025-11-06 19:00:00';
-- DATEDIFF(date1, date2)	计算两个日期之间的差值（结果为天数）
-- 求出2011-11-11 和 1990-1-1 相差多少天
SELECT DATEDIFF('2011-11-11', '1990-01-01') FROM DUAL;
SELECT CEILING(DATEDIFF('2011-11-11', '1990-01-01') / 365) FROM DUAL;
-- 求出你活了多少天
SELECT DATEDIFF(CURRENT_DATE(), '2003-09-01') FROM DUAL;
SELECT DATEDIFF(CURRENT_DATE(), '2003-09-01') / 365 FROM DUAL;
-- 如果你能活到80岁，求出你还能活多少天
SELECT DATEDIFF(DATE_ADD('2003-09-01', INTERVAL 80 YEAR), NOW()) FROM DUAL;
-- TIMEDIFF(date1, date2)	计算两个时间之间的差值（结果为时:分:秒格式）
SELECT TIMEDIFF('10:11:11', '06:10:10') FROM DUAL;
/*
DATE ADD()中的 interval 后面可以是 year minute second day 等
DATE SUB()中的 interval 后面可以是 year minute second hour day 等
DATEDIFF(date1,date2)得到的是天数，而且是date1-date2 的天数，因此可以取负数
这四个函数的日期类型可以是 date,datetime 或者 timestamp
*/



-- NOW()	返回当前日期和时间
SELECT NOW() FROM DUAL;
-- YEAR(Month)/DATE(datetime)	提取年份或日期部分（注：此处可能有误，应为 YEAR(datetime) 或 MONTH(datetime)）
SELECT YEAR(NOW()) FROM DUAL;
SELECT MONTH(NOW()) FROM DUAL;
SELECT DAY(NOW()) FROM DUAL;
SELECT MONTH('2011-11-10') FROM DUAL;
-- UNIX_TIMESTAMP():返回的是1970-1-1到现在的秒数
SELECT UNIX_TIMESTAMP() / (60 * 60 * 24 * 365) FROM DUAL;
-- FROM_UNIXTIME()	将 Unix 时间戳转换为可读的日期时间格式
SELECT FROM_UNIXTIME(1, '%Y-%m-%d') FROM DUAL;
SELECT FROM_UNIXTIME(1616161616, '%Y-%m-%d %H:%i:%s') FROM DUAL;
SELECT FROM_UNIXTIME(UNIX_TIMESTAMP(), '%Y-%m-%d %H:%i:%s') FROM DUAL;