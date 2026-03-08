-- Calculate total revenue generated from pizza sales

USE pizza;
SELECT 
    ROUND(SUM(pizzas.price * order_details_1.quantity),2) AS 'Total Revenue'
FROM
    order_details_1
        JOIN
    pizzas ON pizzas.pizza_id = order_details_1.pizza_id;