CREATE TABLE d_dt_ts_table(
	birthday DATE, -- 生日
	jobtime DATETIME, -- 记录年月日 时分秒
	login_time TIMESTAMP 
		NOT NULL DEFAULT CURRENT_TIMESTAMP
		ON UPDATE CURRENT_TIMESTAMP
	-- 登录时间 如果要自动更新，需要配置
);
SELECT * FROM d_dt_ts_table;

INSERT INTO d_dt_ts_table(birthday, jobtime) 
	VALUES('2022-11-11', '2022-11-11 10:10:10');
SELECT * FROM d_dt_ts_table;