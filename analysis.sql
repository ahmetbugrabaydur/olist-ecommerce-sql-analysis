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
-- Top 5 product categories by revenue
SELECT product_category_name_english, SUM(price) FROM order_items JOIN products ON order_items.product_id = products.product_id JOIN product_category_name_translation ON products.product_category_name = product_category_name_translation.product_category_name GROUP BY product_category_name_english ORDER BY SUM(price) DESC LIMIT 5;
-- Count of orders with total payment above average
WITH order_totals AS (SELECT order_id, SUM(payment_value) AS total_payments FROM order_payments GROUP BY order_id) SELECT COUNT(*) FROM order_totals WHERE total_payments > (SELECT AVG(total_payments) FROM order_totals);
-- Month-over-month order comparison (CTE + LAG Window Function)
WITH monthly_orders AS (SELECT strftime('%Y-%m',order_purchase_timestamp) AS order_month, COUNT(*) AS order_count FROM orders GROUP BY order_month) SELECT order_month, order_count, LAG(order_count) OVER (ORDER BY order_month) AS prev_month_orders FROM monthly_orders;


