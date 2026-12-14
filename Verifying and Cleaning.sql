--Check total records
SELECT COUNT(*) AS total_records
FROM sales;

--Display first 10 rows
SELECT * FROM sales
LIMIT 10;

--Check column names and data types
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'sales'
ORDER BY ordinal_position

--Check order date range
SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM sales;

--Calculate overall business KPIs
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales;

--Check duplicate row IDs
SELECT
    row_id,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY row_id
HAVING COUNT(*) > 1;

--Check missing values
SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) AS missing_profit
FROM sales;

--Check negative profit
SELECT *
FROM sales
WHERE profit < 0
ORDER BY profit ASC

--Check invalid sales values
SELECT *
FROM sales
WHERE sales <= 0

--Check shipping dates
SELECT *
FROM sales
WHERE ship_date < order_date;