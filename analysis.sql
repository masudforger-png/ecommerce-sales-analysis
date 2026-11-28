
-- E-COMMERCE SALES ANALYSIS
-- SQL Business Analysis

-- 1. Total Sales, Profit and Orders
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(sales), 2) AS average_order_value
FROM ecommerce_sales;

-- 2. Category-wise Sales
SELECT
    category,
    SUM(sales) AS total_sales
FROM ecommerce_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 3. Region-wise Performance
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Monthly Sales Trend
SELECT
    SUBSTR(order_date, 1, 7) AS month,
    SUM(sales) AS monthly_sales
FROM ecommerce_sales
GROUP BY month
ORDER BY month;

-- 5. Top 10 Products
SELECT
    product,
    SUM(sales) AS total_sales
FROM ecommerce_sales
GROUP BY product
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS total_orders,
    SUM(sales) AS total_sales
FROM ecommerce_sales
GROUP BY payment_method
ORDER BY total_sales DESC;
