USE superstoredb;

-- 1. Check total rows and preview sample records
SELECT COUNT(*) AS total_rows FROM orders;
SELECT * FROM orders LIMIT 10;

-- 2. Check for missing or blank values in key columns
SELECT
    SUM(CASE WHEN `Order ID` IS NULL OR TRIM(`Order ID`) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN `Customer ID` IS NULL OR TRIM(`Customer ID`) = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN `Sales` IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN `Profit` IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM orders;

-- 3. Check duplicate exact rows
SELECT COUNT(*) - COUNT(DISTINCT `Row ID`, `Order ID`, `Product ID`, `Sales`, `Quantity`, `Profit`) AS duplicate_rows
FROM orders;
