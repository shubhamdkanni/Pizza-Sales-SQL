-- Retrieve total no of orders

USE pizza;
-- SELECT COUNT(*) FROM orders;
SELECT COUNT(order_id) as 'Total Orders' FROM orders;
