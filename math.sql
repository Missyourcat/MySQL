-- 函数	说明
-- ABS(num)	绝对值
SELECT ABS(10) FROM DUAL;
SELECT ABS(-10) FROM DUAL;
-- BIN(decimal_number)	十进制转二进制
SELECT BIN(10) FROM DUAL;
-- CEILING(number2)	向上取整，得到比 num2 大的最小整数
SELECT CEILING(1.1) FROM DUAL;
SELECT CEILING(-1.1) FROM DUAL;
-- CONV(number2, from_base, to_base)	进制转换 convert
SELECT CONV(8, 10, 2) FROM DUAL; /*十进制的8转换为二进制输出*/
SELECT CONV(16, 16, 10) FROM DUAL;
-- FLOOR(number2)	向下取整，得到比 num2 小的最大整数
SELECT FLOOR(1.1)FROM DUAL;
SELECT FLOOR(-1.1)FROM DUAL;
-- FORMAT(number, decimal_places)	保留小数位数
SELECT FORMAT(78.123456, 3) FROM DUAL;/*会四舍五入*/

-- HEX(DecimalNumber)	转十六进制
SELECT HEX(10) FROM DUAL;
-- LEAST(number, number2 [...])	求最小值
SELECT LEAST(0, 1, -10, 4) FROM DUAL;
-- MOD(numerator, denominator)	求余
SELECT MOD(10, 3) FROM DUAL;
-- RAND([seed])	随机数生成，范围为 0 ≤ v ≤ 1.0
SELECT RAND(3) FROM DUAL;
SELECT RAND() FROM DUAL;
-- 使用RAND()每次返回不同的随机数，使用RAND(seed) 返回随机数，如果seed不变，随机数也不变