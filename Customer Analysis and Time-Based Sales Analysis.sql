--top 10 highest-spending customers.
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_spending,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY customer_id, customer_name
ORDER BY total_spending DESC
LIMIT 10;

--Which customer segment generates the highest revenue.
SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;

--Find customers who generate losses
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY customer_id, customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

--customer spend on average per order.
SELECT
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM sales;

--Customers with more than 5 orders.
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales
GROUP BY customer_id, customer_name
HAVING COUNT(DISTINCT order_id) > 5
ORDER BY total_orders DESC;

--Rank customers based on spending.
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS customer_rank
FROM sales
GROUP BY customer_id, customer_name
ORDER BY customer_rank;

--Year-wise sales
SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY sales_year;

--Month-wise sales analysis
SELECT
    EXTRACT(MONTH FROM order_date) AS month_number,
    TO_CHAR(order_date, 'Month') AS month_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales
GROUP BY
    EXTRACT(MONTH FROM order_date),
    TO_CHAR(order_date, 'Month')
ORDER BY month_number;

--Find the best-performing month and year
SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS sales_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY total_sales DESC
LIMIT 1;

