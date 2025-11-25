-- 显示出那些没有员工的部门
SELECT dname, ename, job
        FROM emp, dept
        WHERE emp.deptno = dept.deptno
        ORDER BY dname;
-- 外连接
-- 左/右外连接（左/右侧的表完全显示）
CREATE TABLE stu(
        id INT,
        `name` VARCHAR(32)
);
INSERT INTO stu VALUES(1, 'jacvk'), (2, 'tom'), (3, 'lik'), (4, 'nono');
SELECT * FROM stu;
CREATE TABLE exam(
        id INT,
        grade INT
);
INSERT INTO exam VALUES(1, 56), (2, 73), (11, 8);
SELECT * FROM exam;
-- 使用左连接（显示所有人的成绩，如果没有成绩，也要显示该人的姓名和id号，成绩显示为空）
SELECT `name`, stu.id 
        FROM stu, exam
        WHERE stu.id = exam.id
;
SELECT `name`, stu.id, grade
        FROM stu LEFT JOIN exam
        ON stu.id = exam.id
;
-- 右连接（显示所有成绩，没有名字匹配显示空）
SELECT `name`, stu.id, grade
        FROM stu RIGHT JOIN exam
        ON stu.id = exam.id
;
-- 列出部门名称和这些部门的员工信息，同时列出那些没有员工的部门。
-- 左连接
SELECT dept.*, ename, job
        FROM dept LEFT JOIN emp
        ON dept.deptno = emp.deptno
;
-- 右连接
SELECT dept.*, ename, job
        FROM emp RIGHT JOIN dept
        ON dept.deptno = emp.deptno
;
-- 在实际开发中，绝大数情况下使用的是前面的连接