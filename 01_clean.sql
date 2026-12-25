-- Input table: sales_raw. Output: sales_clean. (SQLite syntax)
DROP TABLE IF EXISTS sales_clean;
CREATE TABLE sales_clean AS
SELECT DISTINCT
  order_id,
  DATE(order_date) AS order_date,
  customer_id,
  UPPER(SUBSTR(TRIM(region),1,1)) || LOWER(SUBSTR(TRIM(region),2)) AS region,
  COALESCE(NULLIF(TRIM(city),''),'Unknown') AS city,
  category,
  product,
  CAST(quantity AS INTEGER) AS quantity,
  CAST(discount AS REAL) AS discount,
  CAST(sales AS REAL) AS sales,
  CAST(profit AS REAL) AS profit
FROM sales_raw;
