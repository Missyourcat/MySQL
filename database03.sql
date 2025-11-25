#备份mysql_db_02和03库中的数据，并恢复
#备份，需要在Dos下执行mysqldump指令，在bin文件夹中、
mysqldump -u root -p -B mysql_db_02 mysql_db_03 > E:\ProgramData\CODE\SQL\bak.sql
DROP DATABASE mysql_db_02;
DROP DATABASE mysql_db_03;
#恢复数据库，在mysql命令行中执行
SOURCE E:\ProgramData\CODE\SQL\bak.sql
#bak.sql全选运行也可