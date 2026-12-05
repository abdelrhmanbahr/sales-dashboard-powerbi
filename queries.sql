-- Sales Performance Dashboard - SQL analysis
-- Database: SalesDB (SQL Server), table: orders
-- Dataset: 5000 retail orders (2023-2025)

-- 0. Quick check: first 5 rows
SELECT TOP 5 * FROM orders;

-- 1. Top 10 orders by sales
SELECT TOP 10 customer_name, city, sales
FROM orders
ORDER BY sales DESC;

-- 2. Top 10 orders by sales in the South region
SELECT TOP 10 customer_name, city, sales
FROM orders
WHERE region = 'South'
ORDER BY sales DESC;

-- 3. Total sales by category
SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Sales and average profit margin by category
SELECT category,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(AVG(profit_margin), 2) AS avg_profit_margin
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 5. Total profit by region
SELECT region, ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- 6. Top 10 customers by profit
SELECT TOP 10 customer_name, ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY customer_name
ORDER BY total_profit DESC;

-- 7. Monthly sales trend (ordered by month number, not name)
SELECT o.[month], month_name, ROUND(SUM(sales), 0) AS total_sales
FROM orders o
GROUP BY [month], month_name
ORDER BY [month];
