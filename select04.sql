-- 对数学成绩排序后输出[升序]
SELECT * FROM student
        ORDER BY math;
-- 按总分从高到低的顺序输出[降序]
SELECT NAME, (chinese + english + math) AS total_score FROM student
        ORDER BY total_score DESC;
-- 对姓崴的同学成绩排序输出(升序) 
SELECT NAME, (chinese + english + math) AS total_score FROM student
        WHERE `NAME` LIKE '崴%'
        ORDER BY (chinese + english + math) ASC;