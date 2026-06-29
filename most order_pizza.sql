-- List the top 5 most ordered pizza types along with their quantities.
-- name of the pizza
-- sum of quantity and show name with quantity

select * from order_details;
select * from pizza_types;
select * from pizzas;

SELECT 
    pt.name, SUM(od.quantity) AS count
FROM
    pizza_types AS pt
        JOIN
    pizzas AS p ON pt.pizza_type_id = p.pizza_type_id
        JOIN
    order_details AS od ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY count DESC
LIMIT 5;
	





