USE superstoredb;

-- 1. Performance by Customer Segment (Consumer, Corporate, Home Office)
SELECT
    `Segment`,
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND(SUM(`Sales`) / NULLIF(COUNT(DISTINCT `Customer ID`), 0), 2) AS revenue_per_customer
FROM orders
GROUP BY `Segment`
ORDER BY total_sales DESC;

-- 2. Top 10 Highest-Spending Customers
SELECT
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM orders
GROUP BY `Customer ID`, `Customer Name`, `Segment`
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Repeat vs. One-Time Customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS customer_count,
    ROUND(SUM(customer_sales), 2) AS total_sales
FROM (
    SELECT
        `Customer ID`,
        COUNT(DISTINCT `Order ID`) AS order_count,
        SUM(`Sales`) AS customer_sales
    FROM orders
    GROUP BY `Customer ID`
) AS cust_summary
GROUP BY customer_type;
