USE superstoredb;

-- 1. How Discount Tiers Affect Profit Margin
SELECT
    CASE
        WHEN `Discount` = 0 THEN 'No Discount (0%)'
        WHEN `Discount` > 0 AND `Discount` <= 0.20 THEN 'Low Discount (1%-20%)'
        WHEN `Discount` > 0.20 AND `Discount` <= 0.50 THEN 'Medium Discount (21%-50%)'
        ELSE 'High Discount (>50%)'
    END AS discount_tier,
    COUNT(*) AS line_items,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND((SUM(`Profit`) / NULLIF(SUM(`Sales`), 0)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY discount_tier
ORDER BY total_sales DESC;

-- 2. Shipping Mode Breakdown
SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS orders_count,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM orders
GROUP BY `Ship Mode`
ORDER BY orders_count DESC;
