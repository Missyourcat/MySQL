USE tmp;
CREATE TABLE sales (
    sale_date DATE,
    scan_time TIME,
    product_code VARCHAR(50),
    quantity_kg DECIMAL(10,3),
    unit_price DECIMAL(10,2),
    sale_type VARCHAR(50),
    is_discount TINYINT COMMENT '1=打折, 0=不打折'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
SET GLOBAL local_infile = ON;
LOAD DATA LOCAL INFILE 'C:/Users/17811/Desktop/附件2.csv'
INTO TABLE sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    @sale_date,
    @scan_time,
    product_code,
    quantity_kg,
    unit_price,
    sale_type,
    @is_discount
)
SET
    sale_date = STR_TO_DATE(@sale_date, '%Y-%m-%d'),
    scan_time = STR_TO_DATE(@scan_time, '%H:%i:%s'),
    is_discount = CASE 
        WHEN @is_discount = '是' THEN 1
        WHEN @is_discount = '否' THEN 0
        ELSE NULL
    END;
CREATE INDEX sales_index ON sales (product_code);
SELECT * FROM sales
        WHERE product_code = '106973990980123';