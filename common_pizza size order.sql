-- Identify the most common pizza size ordered.
-- find out size,quantity based

select * from order_details;
select * from pizzas;
SELECT 
    p.size, SUM(od.quantity) AS quantity
FROM
    order_details AS od
        JOIN
    pizzas AS p ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY quantity DESC
LIMIT 1;

