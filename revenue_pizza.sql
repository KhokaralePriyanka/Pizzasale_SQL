USE pizza_project;
SELECT * FROM orders;
SELECT * FROM pizzas;
SELECT * FROM order_details;
SELECT * FROM pizza_types;

SELECT 
    ROUND(SUM(od.quantity * p.price), 0)
FROM
    order_details AS od
        JOIN
    pizzas AS p ON od.pizza_id = p.pizza_id;



