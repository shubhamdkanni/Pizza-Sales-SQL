-- Group the orders by date and calculate the average 
-- no of pizzas ordered per day

USE pizza;
SELECT 
    ROUND(AVG(total_quantity), 0) AS Average
FROM
    (SELECT 
        orders.order_date,
            SUM(order_details_1.quantity) AS total_quantity
    FROM
        orders
    JOIN order_details_1 ON order_details_1.order_id = orders.order_id
    GROUP BY order_date) AS data;