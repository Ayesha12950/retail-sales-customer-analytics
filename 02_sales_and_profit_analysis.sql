USE superstoredb;

-- 1. Overall KPIs: Total Revenue, Total Profit, Profit Margin %, and Total Orders
SELECT
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND((SUM(`Profit`) / NULLIF(SUM(`Sales`), 0)) * 100, 2) AS profit_margin_pct
FROM orders;

-- 2. Sales & Profit by Category (ranked by profit)
SELECT
    `Category`,
    COUNT(DISTINCT `Order ID`) AS orders_count,
    SUM(`Quantity`) AS units_sold,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND((SUM(`Profit`) / NULLIF(SUM(`Sales`), 0)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY `Category`
ORDER BY total_profit DESC;

-- 3. Bottom 10 Sub-Categories by Profit (spot loss-making products)
SELECT
    `Category`,
    `Sub-Category`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM orders
GROUP BY `Category`, `Sub-Category`
ORDER BY total_profit ASC
LIMIT 10;

-- 4. Regional & State Sales Performance
SELECT
    `Region`,
    `State`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM orders
GROUP BY `Region`, `State`
ORDER BY total_sales DESC
LIMIT 15;
