-- Active: 1761653851191@@127.0.0.1@3306@school
-- 🎯 背景描述：
-- 设学校环境如下：
-- 一个系有若干个专业，每个专业一年只招一个班，每个班有若干个学生。
-- 现要建立关于系、学生、班级的数据库。

-- 📚 关系模式定义：
-- 班 CLASS（班号 classid，专业名 subject，系名 deptname，入学年份 enrolltime，人数 num）
-- 学生 STUDENT（学号 studentid，姓名 name，年龄 age，班号 classid）
-- 系 DEPARTMENT（系号 departmentid，系名 deptname）

-- (1) 建表，在定义中要求声明：
-- 1.1 每个表的主外码。
-- 1.2 deptname 是唯一约束。
-- 1.3 学生姓名不能为空。
CREATE DATABASE school;
USE school;
-- 班 CLASS（班号 classid，专业名 subject，系名 deptname，入学年份 enrolltime，人数 num）
CREATE TABLE `CLASS`(
        class_id INT,
        `subject` VARCHAR(32) NOT NULL DEFAULT '',
        deptname VARCHAR(32) NOT NULL DEFAULT '',
        enrolltime YEAR NOT NULL DEFAULT '0001',
        num INT NOT NULL DEFAULT 0,
        PRIMARY KEY(class_id)
);

-- 学生 STUDENT（学号 studentid，姓名 name，年龄 age，班号 classid
CREATE TABLE STUDENT(
        student_id INT,
        `name` VARCHAR(32) NOT NULL DEFAULT '',
        age INT NOT NULL DEFAULT 0,
        class_id INT,
        PRIMARY KEY AUTO_INCREMENT(student_id),
        FOREIGN KEY (class_id) REFERENCES `CLASS`(class_id) 
);

-- 系 DEPARTMENT（系号 departmentid，系名 deptname）
CREATE TABLE DEPARTMENT(
        departmentid INT(3) ZEROFILL AUTO_INCREMENT,
        deptname VARCHAR(32), -- NOT NULL
        PRIMARY KEY (departmentid),
        UNIQUE(deptname)
);
DROP TABLE `CLASS`;
DROP TABLE STUDENT;
DROP TABLE DEPARTMENT;
ALTER TABLE DEPARTMENT AUTO_INCREMENT = 001;
-- (2) 插入如下数据：
-- DEPARTMENT 表：
-- 001, 数学；
-- 002, 计算机；
-- 003, 化学；
-- 004, 中文；
-- 005, 经济；
INSERT INTO DEPARTMENT VALUES(001,'数学');
INSERT INTO DEPARTMENT(deptname) VALUES('计算机');
INSERT INTO DEPARTMENT(deptname) VALUES('化学');
INSERT INTO DEPARTMENT(deptname) VALUES('中文');
INSERT INTO DEPARTMENT(deptname) VALUES('经济');
SELECT * FROM department
        ORDER BY departmentid;
-- CLASS 表：
-- 101, 软件, 计算机, 1995, 20；
-- 102, 微电子, 计算机, 1996, 30；
-- 111, 无机化学, 化学, 1995, 29；
-- 112, 高分子化学, 化学, 1996, 25；
-- 121, 统计数学, 数学, 1995, 20；
-- 131, 现代语言, 中文, 1996, 20；
-- 141, 国际贸易, 经济, 1997, 30；
-- 142, 国际金融, 经济, 1996, 14；
INSERT INTO `CLASS` VALUES(101, '软件', '计算机', '1995', 20);
INSERT INTO `CLASS` VALUES(102, '微电子', '计算机', '1996', 20),
                (111, '无机化学', '化学', '1995', 29),
                (112, '高分子化学', '化学', '1996', 25),
                (121, '统计数学', '数学', '1995', 20),
                (131, '现代语言', '中文', '1996', 20),
                (141, '国际贸易', '经济', '1997', 30),
                (142, '国际金融', '经济', '1996', 14);
SELECT * FROM `CLASS`;
-- STUDENT 表：
-- 8101, 张三, 18, 101；
-- 8102, 钱四, 16, 121；
-- 8103, 王玲, 17, 131；
-- 8105, 李飞, 19, 102；
-- 8109, 赵四, 18, 141；
-- 8110, 李可, 20, 142；
-- 8201, 张可, 18, 111；
-- 8302, 周瑜, 16, 112；
-- 8203, 王亮, 17, 111；
-- 8305, 董庆, 19, 102；
-- 8409, 赵龙, 18, 101；
-- 8510, 李丽, 20, 142；
INSERT INTO STUDENT VALUES (8101, '张三', 18, 101);
INSERT INTO STUDENT VALUES (8102, '钱四', 16, 121),
                (8103, '王玲', 17, 131),
                (8105, '李飞', 19, 102),
                (8109, '赵四', 18, 141),
                (8110, '李可', 20, 142),
                (8201, '张可', 18, 111),
                (8302, '周瑜', 16, 112),
                (8203, '王亮', 17, 111),
                (8305, '董庆', 19, 102),
                (8409, '赵龙', 18, 101),
                (8510, '李丽', 20, 142);
SELECT * FROM STUDENT;
-- (3) 完成以下查询功能：
-- 3.1 找出所有姓李的学生。
SELECT name FROM STUDENT
                WHERE name LIKE '李%';
-- 3.2 列出所有开设超过1个专业的系的名字。
SELECT COUNT(*), deptname FROM `CLASS`
        GROUP BY deptname
        HAVING COUNT(subject) > 1;

-- 3.3 列出人数大于等于30的系的编号和名字。
SELECT deptname, SUM(num) 
        FROM class
        GROUP BY deptname
        HAVING SUM(num) >= 30;
SELECT departmentid, tmp.deptname  FROM department, (
        SELECT deptname, SUM(num) 
        FROM class
        GROUP BY deptname
        HAVING SUM(num) >= 30
        ) tmp   
        WHERE tmp.deptname = department.deptname;

-- (4) 学校又新增加了一个物理系，编号为 006
INSERT iNTO department(deptname) VALUES('物理');
SELECT * FROM department;
-- (5) 学生张三退学，请更新相关的表
START TRANSACTION;
UPDATE class SET num = num - 1
        WHERE class_id = (SELECT class_id FROM student WHERE NAME = '张三');
DELETE FROM student WHERE `NAME` = '张三';
SELECT * FROM student;
SELECT * FROM class;