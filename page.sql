-- 基本语法：SELECT ...  limit start，rows
-- 表示从start + 1 行开始取，取出rows行，start从0开始计算
-- 分页查询
-- 按雇员的id号升序取出，每页显示3条记录，请分别显示第1页，第2页，第3页
SELECT * FROM emp
        ORDER BY empno
        LIMIT 0, 3;
SELECT * FROM emp
        ORDER BY empno
        LIMIT 3, 3;
SELECT * FROM emp
        ORDER BY empno
        LIMIT 12, 3;
-- 公式推导
/*
SELECT * FROM emp
        ORDER BY empno
        LIMIT 每页显示记录数 * （第几页 - 1）, 每页显示记录数;
*/
-- 按雇员的empno号降序取出，每页显示5条记录。请分别显示第3页，第5页对应的sql语句
SELECT * FROM emp
        ORDER BY empno DESC
        LIMIT 10, 5;
SELECT * FROM emp
        ORDER BY empno DESC
        LIMIT 20, 5;
