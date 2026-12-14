--Which shipping mode is used most frequentlySELECT
SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY ship_mode
ORDER BY total_orders DESC;

--Which shipping mode generates the highest sales and profit
SELECT
    ship_mode,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY ship_mode
ORDER BY total_profit DESC;

