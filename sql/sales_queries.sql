-- Sales Data Project - SQL queries (DuckDB / PostgreSQL style)
-- Table: sales (columns use underscores: Order_Date, Sub_Category, ...)

-- Q1. Row count and date range
SELECT COUNT(*) AS total_rows, MIN(Order_Date) AS first_order, MAX(Order_Date) AS last_order
FROM sales;

-- Q2. Main KPIs
SELECT ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit,
       SUM(Quantity) AS total_qty,
       COUNT(DISTINCT Order_ID) AS total_orders,
       COUNT(DISTINCT Customer_ID) AS total_customers,
       ROUND(100.0*SUM(Profit)/SUM(Sales),2) AS profit_margin_pct
FROM sales;

-- Q3. Region-wise sales, profit, margin
SELECT Region, ROUND(SUM(Sales),2) AS sales, ROUND(SUM(Profit),2) AS profit,
       ROUND(100.0*SUM(Profit)/SUM(Sales),2) AS margin_pct
FROM sales GROUP BY Region ORDER BY sales DESC;

-- Q4. Category-wise profit
SELECT Category, ROUND(SUM(Sales),2) AS sales, ROUND(SUM(Profit),2) AS profit,
       ROUND(100.0*SUM(Profit)/SUM(Sales),2) AS margin_pct
FROM sales GROUP BY Category ORDER BY profit DESC;

-- Q5. Top 5 customers by sales
SELECT Customer_ID, Customer_Name, ROUND(SUM(Sales),2) AS total_sales, ROUND(SUM(Profit),2) AS total_profit
FROM sales GROUP BY Customer_ID, Customer_Name ORDER BY total_sales DESC LIMIT 5;

-- Q6. Top 5 products by sales
SELECT Product_Name, Sub_Category, ROUND(SUM(Sales),2) AS total_sales, SUM(Quantity) AS qty
FROM sales GROUP BY Product_Name, Sub_Category ORDER BY total_sales DESC LIMIT 5;

-- Q7. Yearly sales and YoY growth
WITH yearly AS (
  SELECT EXTRACT(YEAR FROM Order_Date) AS yr, SUM(Sales) AS sales, SUM(Profit) AS profit
  FROM sales GROUP BY EXTRACT(YEAR FROM Order_Date)
)
SELECT yr, ROUND(sales,2) AS sales, ROUND(profit,2) AS profit,
       ROUND(100.0*(sales - LAG(sales) OVER (ORDER BY yr)) / LAG(sales) OVER (ORDER BY yr), 2) AS yoy_growth_pct
FROM yearly ORDER BY yr;

-- Q8. Top 3 months by sales
SELECT EXTRACT(YEAR FROM Order_Date) AS yr, EXTRACT(MONTH FROM Order_Date) AS mth, ROUND(SUM(Sales),2) AS sales
FROM sales GROUP BY 1, 2 ORDER BY sales DESC LIMIT 3;

-- Q9. Average shipping days per ship mode
SELECT Ship_Mode, ROUND(AVG(DATEDIFF('day', Order_Date, Ship_Date)),2) AS avg_ship_days
FROM sales GROUP BY Ship_Mode ORDER BY avg_ship_days;

-- Q10. Discount bands vs profit
SELECT CASE WHEN Discount = 0 THEN '1. No discount'
            WHEN Discount <= 0.2 THEN '2. Up to 20%'
            WHEN Discount <= 0.4 THEN '3. 20-40%'
            ELSE '4. Above 40%' END AS discount_band,
       COUNT(*) AS orders, ROUND(SUM(Sales),2) AS sales, ROUND(SUM(Profit),2) AS profit
FROM sales GROUP BY 1 ORDER BY 1;

-- Q11. Loss-making orders
SELECT COUNT(*) AS loss_orders, ROUND(SUM(Profit),2) AS total_loss,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM sales),2) AS pct_of_orders
FROM sales WHERE Profit < 0;

-- Q12. Rank sub-categories by profit within category
SELECT Category, Sub_Category, ROUND(SUM(Profit),2) AS profit,
       RANK() OVER (PARTITION BY Category ORDER BY SUM(Profit) DESC) AS rank_in_category
FROM sales GROUP BY Category, Sub_Category ORDER BY Category, rank_in_category;

-- Q13. Monthly sales running total (first 6 months)
WITH monthly AS (
  SELECT DATE_TRUNC('month', Order_Date) AS month_start, SUM(Sales) AS sales
  FROM sales GROUP BY 1
)
SELECT CAST(month_start AS DATE) AS month_start, ROUND(sales,2) AS sales,
       ROUND(SUM(sales) OVER (ORDER BY month_start),2) AS running_total
FROM monthly ORDER BY month_start LIMIT 6;

-- Q14. Loyal customers (more than 20 orders)
SELECT Customer_ID, Customer_Name, COUNT(DISTINCT Order_ID) AS orders, ROUND(SUM(Sales),2) AS total_sales
FROM sales GROUP BY Customer_ID, Customer_Name
HAVING COUNT(DISTINCT Order_ID) > 20 ORDER BY orders DESC;

-- Q15. States with margin below overall margin
SELECT State, ROUND(100.0*SUM(Profit)/SUM(Sales),2) AS margin_pct
FROM sales GROUP BY State
HAVING 100.0*SUM(Profit)/SUM(Sales) < (SELECT 100.0*SUM(Profit)/SUM(Sales) FROM sales)
ORDER BY margin_pct;
