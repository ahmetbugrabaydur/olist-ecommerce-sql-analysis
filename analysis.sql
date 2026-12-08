-- Distribution of order statuses
SELECT order_status, COUNT(*)  FROM orders GROUP BY order_status;
-- Top 5 cities by number of customers
SELECT customer_city, COUNT(*) FROM customers GROUP BY customer_city ORDER BY COUNT(*) DESC LIMIT 5;

