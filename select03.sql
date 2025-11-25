SELECT * FROM student;
-- 1. 查询姓名为崴比巴步2的学生成绩
SELECT * FROM student 
        WHERE `NAME` = '崴比巴步2';
-- 2. 查询英语成绩大于50分的同学
SELECT * FROM student 
        WHERE english > 50;
-- 3. 查询总分大于200分的所有同学
SELECT * FROM student 
       WHERE (chinese + english + math) > 200;
-- 4. 查询math大于60并且(and)id大于4的学生成绩
SELECT * FROM student 
        WHERE math > 60 AND id > 4;
-- 5. 查询英语成绩大于语文成绩的同学
SELECT * FROM student 
        WHERE english > chinese;
-- 6. 查询总分大于200分 并且 数学成绩小于语文成绩的，带巴字的同学
SELECT * FROM student 
        WHERE (chinese + english + math) > 200 AND math < chinese AND `NAME` LIKE '%巴%';

-- 1. 查询英语分数在 60 - 90 之间的同学
SELECT * FROM student 
        WHERE english >= 60 AND english <= 90;
SELECT * FROM student 
        WHERE english BETWEEN 60 AND 90;--[闭区间]
-- 2. 查询数学分数为89，90，91的同学
SELECT * FROM student 
        WHERE math = 89 OR math = 90 OR math = 91;
SELECT * FROM student 
        WHERE math IN (89, 90, 91);
-- 3. 查询所有姓崴的同学的成绩
SELECT * FROM student 
        WHERE `NAME` LIKE '崴%';
-- 4. 查询数学分 > 80 ,语文分> 80 的同学
SELECT * FROM student 
        WHERE math > 80 OR chinese > 80;
-- 5. 查询语文分数在70 - 80 之间的同学
SELECT * FROM student
        WHERE chinese BETWEEN 70 AND 90;
-- 6. 查询总分在189，190，191的同学
SELECT * FROM student
        WHERE (chinese + english + math) IN (189, 190,191);
-- 7. 查询所有姓李 或者 姓宋的
SELECT * FROM student
        WHERE `NAME` LIKE '李%' OR `NAME` LIKE '宋%';