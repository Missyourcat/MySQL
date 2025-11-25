-- 统计一个班级共有多少学生
SELECT COUNT(*) FROM student;
-- 统计数学成绩大于90的学生有多少个
SELECT COUNT(*) FROM student
        WHERE math > 90;
-- 统计总分大于250的人数有多少
SELECT COUNT(*) FROM student
        WHERE (chinese + english + math) > 150;
-- count(*)和count(列)的区别
-- 解释： coun(*)返回满足条件的记录的行数
-- count(列)：统计满足条件的某列有多少个，但是会排除为null
CREATE TABLE t15(
        `name` VARCHAR(20)
);
INSERT INTO t15 VALUES('tom');
INSERT INTO t15 VALUES('jack');
INSERT INTO t15 VALUES('mary');
INSERT INTO t15 VALUES(NULL);
SELECT * FROM t15;
SELECT COUNT(*) FROM t15; -- 4
SELECT COUNT(`name`) FROM t15; -- 3

-- 统计一个班级数学总成绩
SELECT SUM(math) FROM student;
-- 统计一个班级语文、英语、数学各科的总成绩
SELECT SUM(math) AS total_math, SUM(english), SUM(chinese) FROM student;
-- 统计一个班级语文、英语、数学的成绩总和
SELECT SUM(chinese + english + math) FROM student;
-- 统计一个班级语文成绩平均分
SELECT SUM(chinese) / COUNT(*) FROM student;

-- 求一个班级数学平均分
SELECT AVG(math) FROM student;
-- 求一个班级总分平均分
SELECT AVG(math + english + chinese) FROM student;

-- 求班级最高分和最低分
SELECT MAX(chinese + english + math), MIN(chinese + english + math) FROM student;
SELECT MAX(math) AS 'max_math', MIN(math) AS 'low_math' FROM student;
