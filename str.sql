-- 函数	说明
SELECT * FROM emp;
-- CHARSET(str)	返回字符串字符集
SELECT CHARSET(ename) FROM emp;
-- CONCAT(string2 [, ...])	连接字符串,将多个列拼接成一列
SELECT CONCAT(ename, ' job is ', job) FROM emp;
-- INSTR(string, substring)	返回 substring 在 string 中出现的位置，没有返回 0
-- dual 亚元表，系统表
SELECT INSTR('oooaaaiiioo', 'aa') FROM DUAL;
-- UCASE(string2)	转换成大写
SELECT UCASE(ename) FROM emp;
-- LCASE(string2)	转换成小写
SELECT LCASE(ename) FROM emp;
-- LEFT(string2, length)	从 string2 中的左边起取 length 个字符
SELECT LEFT(ename, 2) FROM emp;
SELECT RIGHT(ename, 2) FROM emp;
-- LENGTH(string)	字符串长度[按照字节]
SELECT LENGTH(ename) FROM emp;
SELECT LENGTH('崴比巴步') FROM emp;
SELECT CHAR_LENGTH('崴比巴步') FROM emp;
-- REPLACE(str, search_str, replace_str)	在 str 中用 replace_str 替换 search_str
-- 如果是manager 就替换成中文经理
SELECT ename, REPLACE(job, 'MANAGER', '经理') FROM emp;
-- STRCMP(string1, string2)	逐字符比较两个字符串大小
SELECT STRCMP('hsp', 'hsp') FROM DUAL;
SELECT STRCMP('hsp', 'jsp') FROM DUAL;
SELECT STRCMP('hsp', 'asp') FROM DUAL;
-- SUBSTRING(str, position [, length])	从 str 的 position 开始（从 1 开始计算），取 length 个字符
SELECT SUBSTRING(ename, 1, 2) FROM emp;
-- LTRIM(string2) / RTRIM(string2) / trim	去除前端空格或后端空格
SELECT LTRIM('   崴比巴步   ') FROM DUAL;
SELECT LENGTH('   崴比巴步   ') FROM DUAL;
SELECT LENGTH(LTRIM('   崴比巴步   ')) FROM DUAL;
SELECT RTRIM('   崴比巴步   ') FROM DUAL;
SELECT LENGTH(RTRIM('   崴比巴步   ')) FROM DUAL;
SELECT TRIM('   崴比巴步   ') FROM DUAL;
SELECT TRIM('   崴比 巴步   ') FROM DUAL;
SELECT LENGTH(TRIM('   崴比巴步   ')) FROM DUAL;
-- 以首字母小写的方式显示所有员工emp表的姓名

SELECT CONCAT(LCASE(LEFT(TRIM(ename), 1)), UCASE(SUBSTRING(TRIM(ename), 2, LENGTH(TRIM(ename))))) FROM emp;
SELECT REPLACE(UCASE(TRIM(ename)), LEFT(UCASE(TRIM(ename)), 1), LCASE(LEFT(UCASE(TRIM(ename)), 1))) FROM emp;