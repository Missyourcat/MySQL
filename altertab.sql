#员工表emp新增一个image列，varchar类型（在resume后面）
ALTER TABLE emp 
	ADD image VARCHAR(32) NOT NULL DEFAULT ' '
	AFTER RESUME;
DESC emp;#显示表结构，查看所以列
#修改job列，使长度为60
ALTER TABLE emp 
	MODIFY job VARCHAR(60) NOT NULL DEFAULT ' ';
#删除sex列
ALTER TABLE emp
	DROP sex;
# 表名改为employee
RENAME TABLE emp TO employee;
DESC employee;
# 修改表的字符集位utf8
ALTER TABLE employee CHARACTER SET utf8mb4
#列名name修改为user_name
ALTER TABLE employee
	CHANGE NAME user_name VARCHAR(32) NOT NULL DEFAULT ' ';
DESC employee;