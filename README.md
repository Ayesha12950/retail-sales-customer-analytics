# retail-sales-customer-analytics
End-to-end Retail Sales and Customer Analytics on the Sample - Superstore dataset using MySQL Workbench.

# Retail Sales & Customer Analytics using SQL

An end-to-end SQL analytics project analyzing the **Sample - Superstore** retail dataset (~9,994 rows) in **MySQL Workbench**. The goal is to uncover revenue and profit drivers, identify loss-making products, understand customer purchasing behavior, and measure the impact of discounts on margins.

---

## Business Problem
Retail businesses often struggle with uneven profitability across product lines, regions, and discount strategies. This project answers key business questions:
- What are our overall sales, profit, and profit margin KPIs?
- Which product categories, sub-categories, and states drive profit—and which lose money?
- Who are our most valuable customer segments, and how many buyers are repeat customers?
- At what point do discounts hurt or eliminate profit margins?
- Which shipping modes are used most frequently, and how do they perform?

---

## Dataset
- **Source:** Sample - Superstore (`Sample - Superstore.csv`)
- **Size:** ~9,994 order line items
- **Database / Table:** `superstoredb.orders`
- **Key Columns:** `Order ID`, `Order Date`, `Ship Mode`, `Customer ID`, `Customer Name`, `Segment`, `Region`, `State`, `Category`, `Sub-Category`, `Sales`, `Quantity`, `Discount`, `Profit`

---

## Project Structure
- `01_data_exploration_and_cleaning.sql` — Row count verification, data preview, missing/blank value checks, and duplicate row checks.
- `02_sales_and_profit_analysis.sql` — Overall KPIs (total orders, sales, profit, profit margin %), category and sub-category profitability, and top state/regional performance.
- `03_customer_analysis.sql` — Performance by customer segment (Consumer, Corporate, Home Office), top 10 highest-spending customers, and repeat vs. one-time buyer breakdown.
- `04_discount_and_shipping_analysis.sql` — Impact of discount tiers (`0%`, `1%–20%`, `21%–50%`, `>50%`) on profit margin and shipping mode breakdown.

---

## Key Business Insights
- **Overall KPIs:** `[Total Orders]` orders | `$[Total Sales]` total sales | `$[Total Profit]` total profit | `[X.X]%` profit margin.
- **Category Performance:** `[Top Category]` generated the highest profit, while `[Loss-Making Sub-Category]` showed the biggest loss.
- **Regional Performance:** `[Top Region / State]` led overall revenue.
- **Customer Behavior:** `[Top Segment]` drove the most sales, and `[X]` customers were repeat buyers vs. `[X]` one-time buyers.
- **Discount Impact:** Profit margins were strongest at `0%` discount and dropped sharply in the `[>50% or 21%-50%]` discount tier.

---

## Recommendations
1. **Cap steep discounts** on low-margin sub-categories where heavy discounting turns orders unprofitable.
2. **Focus retention campaigns** on top-spending customers and high-value segments to grow repeat orders.
3. **Review pricing and costs** for consistently loss-making sub-categories and underperforming states.

---

## Tools & Skills Used
- **Database:** MySQL / MySQL Workbench
- **SQL Concepts:** Aggregations (`SUM`, `COUNT`, `ROUND`), `CASE WHEN`, subqueries, `GROUP BY`, `ORDER BY`, `NULLIF`, data quality checks
- **Version Control:** GitHub

