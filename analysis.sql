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
-- Monthly order distribution
SELECT strftime('%Y-%m',order_purchase_timestamp) AS order_month, COUNT(*) FROM orders GROUP BY order_month ORDER BY order_month ASC;
-- Cities with more than 500 customers
SELECT customer_city, COUNT(*) FROM customers GROUP BY customer_city HAVING COUNT(*) > 500 ORDER BY COUNT(*) DESC;
-- Payment value segmentation
SELECT CASE WHEN payment_value < 100 THEN 'Low' WHEN payment_value < 500 THEN 'Medium' ELSE 'High' END AS payment_segment, COUNT(*) FROM order_payments GROUP BY payment_segment;
