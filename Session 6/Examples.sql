-- Session 6, examples
USE session6_complex_queries

-- Slide 3
-- Subqueries: the basic idea
SELECT AVG(price)
FROM products;

-- Slide 4
-- Subqueries in WHERE: single value
SELECT product_name, category, price
FROM products
WHERE price > (
  SELECT AVG(price)
  FROM products
)
ORDER BY price DESC;

-- Slide 5
-- Subqueries in WHERE: multiple values
SELECT full_name, city, email
FROM customers
WHERE customer_id IN (
  SELECT customer_id
  FROM orders
);

-- Same query using JOIN
SELECT full_name, city, email
FROM customers AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id;


-- Slide 6
-- Derived tables in FROM
SELECT customer_id, total_spent
FROM (
  SELECT customer_id, SUM(total_amount) AS total_spent
  FROM orders
  GROUP BY customer_id
  ) AS totals
ORDER BY total_spent DESC;

-- Slide 7
-- Calculated fields from subqueries
SELECT product_name, price, (
  SELECT AVG(price)
  FROM products
  ) AS avg_price,
  price - (
    SELECT AVG(price)
    FROM products
    ) AS diff_from_avg
FROM products;

-- Slide 8
-- Combining results with UNION (698 records)
SELECT full_name, city
FROM customers
UNION
SELECT full_name, city
FROM archived_customers;

-- Slide 10
-- Sorting combined results (770 records)
SELECT full_name, city
FROM customers
UNION ALL
SELECT full_name, city
FROM archived_customers
ORDER BY city, full_name;

