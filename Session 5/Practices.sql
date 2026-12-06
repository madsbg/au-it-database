-- Session 5, practices slide 16
SELECT * FROM orders;

-- Return customer_name, city, and product_name using CONCAT, TRIM, and aliases.
SELECT CONCAT_WS(" ", TRIM(customer_first_name), TRIM(customer_last_name)) AS customer_name, city, product_name 
FROM orders;

-- Return product_name, quantity, unit_price, and a calculated line_total column.
SELECT product_name, quantity, unit_price, quantity * unit_price AS line_total
FROM orders;

-- Show the number of completed orders per city.
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city;

-- Show total completed sales per city and sort from highest to lowest.
SELECT city, COUNT(*) AS completed_orders
FROM orders
WHERE status = 'Completed'
GROUP BY city
ORDER BY completed_orders DESC;

-- Show only cities whose completed sales are above a threshold using HAVING.
SELECT city, COUNT(*) AS completed_orders
FROM orders
WHERE status = 'Completed'
GROUP BY city
HAVING completed_orders > 2
ORDER BY completed_orders DESC;

