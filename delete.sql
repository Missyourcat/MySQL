-- 删除表中名称为 '老妖精'的记录。
DELETE FROM employee
        WHERE user_name = '老妖精';
-- 删除表中所有记录
DELETE FROM employee;
-- Delete语句不能删除某一列的值（可以使用update设为 null 或者 ''）
UPDATE employee SET job = ''  WHERE user_name = '老妖精';
SELECT * FROM employee;