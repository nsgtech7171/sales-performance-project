-- 1. Yearly sales, profit and margin
SELECT STRFTIME('%Y',order_date) AS year, ROUND(SUM(sales)) AS sales, ROUND(SUM(profit)) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM sales_clean GROUP BY year ORDER BY year;

-- 2. Performance by region
SELECT region, ROUND(SUM(sales)) AS sales, ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM sales_clean GROUP BY region ORDER BY sales DESC;

-- 3. Effect of discount on profit
SELECT discount, COUNT(*) AS orders, ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM sales_clean GROUP BY discount ORDER BY discount;

-- 4. Top product in each category (window function)
WITH p AS (SELECT category, product, SUM(profit) AS profit FROM sales_clean GROUP BY category, product),
r AS (SELECT *, RANK() OVER (PARTITION BY category ORDER BY profit DESC) AS rnk FROM p)
SELECT category, product, ROUND(profit) AS profit FROM r WHERE rnk=1;

-- 5. Monthly sales with month-on-month growth
WITH m AS (SELECT STRFTIME('%Y-%m',order_date) AS month, SUM(sales) AS sales FROM sales_clean GROUP BY month)
SELECT month, ROUND(sales) AS sales,
       ROUND(100.0*(sales-LAG(sales) OVER (ORDER BY month))/LAG(sales) OVER (ORDER BY month),1) AS mom_pct
FROM m ORDER BY month;
