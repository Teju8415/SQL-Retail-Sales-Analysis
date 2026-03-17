-- SQL Retail Sales Analysis
-- Author: Tejaswini Gurrapu

-- 1. View the Dataset
SELECT *
FROM sales_data;

-- 2. Total Sales
SELECT SUM(sales) AS total_sales
FROM sales_data;

-- 3. Total Profit
SELECT SUM(profit) AS total_profit
FROM sales_data;

-- 4. Total Orders
SELECT COUNT(order_id) AS total_orders
FROM sales_data;

-- 5. Sales by Category
SELECT category, SUM(sales) AS total_sales
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

-- 6. Profit by Category
SELECT category, SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_profit DESC;

-- 7. Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- 8. Top 5 Products by Sales
SELECT product_name, SUM(sales) AS total_sales
FROM sales_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

-- 9. Average Sales
SELECT AVG(sales) AS average_sales
FROM sales_data;

-- 10. Monthly Sales Trend
SELECT MONTH(order_date) AS month,
SUM(sales) AS total_sales
FROM sales_data
GROUP BY MONTH(order_date)
ORDER BY month;