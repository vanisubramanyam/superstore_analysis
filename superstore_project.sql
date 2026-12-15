use superstore_db;
describe orders;
USE superstore_db;
TRUNCATE TABLE orders;

LOAD DATA LOCAL INFILE 'C:/data/superstore_cleaned.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(row_id, order_id, @order_date, @ship_date, ship_mode, customer_id, customer_name, segment, country, city, state, postal_code, region, product_id, category, sub_category, product_name, sales, quantity, discount, profit)
SET
order_date = STR_TO_DATE(@order_date, '%d-%m-%Y'),
ship_date = STR_TO_DATE(@ship_date, '%d-%m-%Y');
select count(*) from orders;
SELECT region, SUM(sales) AS sales
FROM orders
GROUP BY region
ORDER BY sales DESC;
SELECT YEAR(order_date) AS year, SUM(sales) AS sales
FROM orders
GROUP BY year
ORDER BY year;
SELECT product_name, SUM(sales) AS sales
FROM orders
GROUP BY product_name
ORDER BY sales DESC
LIMIT 5;
SELECT sub_category, SUM(profit) AS profit
FROM orders
GROUP BY sub_category
ORDER BY profit ASC
LIMIT 5;

SELECT segment, SUM(sales) AS sales, COUNT(*) AS total_orders
FROM orders
GROUP BY segment;
SELECT ship_mode, COUNT(*) AS orders, SUM(sales) AS sales
FROM orders
GROUP BY ship_mode;
SELECT state, SUM(profit) AS profit
FROM orders
GROUP BY state
ORDER BY profit DESC
LIMIT 5;