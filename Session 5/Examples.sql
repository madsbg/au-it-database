select product_category ,count(*) from orders
group by orders.product_category;

SELECT city,
COUNT(*) AS completed_orders,
SUM(quantity * unit_price) AS total_sales
FROM orders
WHERE status = 'Completed'
GROUP BY city
HAVING total_sales > 1000
ORDER BY total_sales DESC;
