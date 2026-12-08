-- Distribution of order statuses
SELECT order_status, COUNT(*)  FROM orders GROUP BY order_status;
-- Top 5 cities by number of customers
SELECT customer_city, COUNT(*) FROM customers GROUP BY customer_city ORDER BY COUNT(*) DESC LIMIT 5;
-- Total and average payment value by payment type
SELECT payment_type, SUM(payment_value), AVG(payment_value) FROM order_payments GROUP BY payment_type ORDER BY SUM(payment_value) DESC;
-- Payment analysis for delivered orders only
SELECT payment_type, SUM(payment_value), AVG(payment_value) FROM order_payments JOIN orders ON order_payments.order_id = orders.order_id WHERE order_status = 'delivered' GROUP BY payment_type ORDER BY SUM(payment_value) DESC;
-- Top 5 best-selling product categories
SELECT product_category_name, COUNT(*) FROM order_items JOIN products ON order_items.product_id = products.product_id GROUP BY product_category_name ORDER BY COUNT(*) DESC LIMIT 5;
