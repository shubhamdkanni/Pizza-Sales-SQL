-- Category wise distribution of pizzas

USE pizza;
SELECT 
    category, COUNT(*)
FROM
    pizza_types
GROUP BY category; 