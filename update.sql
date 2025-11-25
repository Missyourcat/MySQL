-- 1. 将所有员工薪水修改为5000元。
UPDATE employee SET salary = 5000; --如果没有带where条件，会修改所有的记录
-- 2. 将姓名为 小妖精 的员工薪水修改为3000元。
UPDATE employee
        SET salary = 3000
        WHERE user_name = '小妖精';
-- 3. 将 老妖精 的薪水 在原有的基础上增加1000元。
UPDATE employee
        SET salary = salary + 1000
        WHERE user_name = '老妖精';
-- 可以修改多个列
UPDATE employee
        SET salary = salary + 1000, job = '捶背'
        WHERE user_name = '老妖精';
SELECT * FROM employee;