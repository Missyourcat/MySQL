CREATE TABLE student(
        id INT NOT NULL DEFAULT 1,
        NAME VARCHAR(20) NOT NULL DEFAULT '',
        chinese FLOAT NOT NULL DEFAULT 0.0,
        english FLOAT NOT NULL DEFAULT 0.0,
        math FLOAT NOT NULL DEFAULT 0.0
);
INSERT INTO student VALUES(1,'崴比巴步1', 50, 23, 90);
INSERT INTO student VALUES(2,'崴比巴步2', 30, 13, 91);
INSERT INTO student VALUES(3,'崴比巴步3', 31, 23, 92);
INSERT INTO student VALUES(4,'崴比巴步4', 35, 33, 81);
INSERT INTO student VALUES(5,'崴比巴步5', 45, 17, 71);
INSERT INTO student VALUES(6,'崴比巴步6', 70, 63, 71);
-- 查询表中所有学生的信息
SELECT * FROM student;
-- 查询表中所有学生的姓名和对应的英语成绩。
SELECT `name`, english FROM student;
-- 过滤表中重复数据distinct
SELECT DISTINCT * FROM student;
SELECT DISTINCT math FROM student;
-- 要查询的记录，每个字段都相同，才会去重
SELECT DISTINCT `name`, english FROM student;