
-- SECTION 2: BUSINESS ANALYSIS QUERIES


-- #Q1. Retrieve the total number of orders placed.
SELECT
    COUNT(order_id) AS total_order
FROM orders;


-- #Q2. Calculate the total revenue generated from pizza sales.
SELECT
    ROUND(SUM(pizzas.price * order_details.quantity), 2) AS total_revenue
FROM pizzas
INNER JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id;


-- #Q3. Identify the highest-priced pizza.
SELECT
    pizza_types.name,
    pizzas.price
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;


-- #Q4. Identify the most common pizza size ordered.
SELECT
    pizzas.size,
    COUNT(order_details.order_details_id) AS count_order
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY count_order DESC;


-- #Q5. List the top 5 most ordered pizza types along with their quantities.
SELECT
    pizza_types.name,
    SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;


-- #Q6. Find the total quantity of each pizza category ordered.
SELECT
    SUM(order_details.quantity) AS quantity,
    pizza_types.category
FROM order_details
JOIN pizzas
    ON order_details.pizza_id = pizzas.pizza_id
JOIN pizza_types
    ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;


-- #Q7. Determine the distribution of orders by hour of the day.
SELECT
    HOUR(order_time) AS hour,
    COUNT(order_id) AS count_order
FROM orders
GROUP BY hour;


-- #Q8. Find the category-wise distribution of pizza types.
SELECT
    COUNT(name) AS pizza_type_count,
    category
FROM pizza_types
GROUP BY category;


-- #Q9. Calculate the average number of pizzas ordered per day.
SELECT
    ROUND(AVG(quantity), 0) AS average_pizzas_order_per_day
FROM (
    SELECT
        orders.order_date,
        SUM(order_details.quantity) AS quantity
    FROM orders
    JOIN order_details
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS order_quantity;


-- #Q10. Determine the top 3 most ordered pizza types based on revenue.
SELECT
    pizza_types.name,
    SUM(pizzas.price * order_details.quantity) AS revenue
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;


-- #Q11. Calculate the percentage contribution of each pizza category to total revenue.
SELECT
    pizza_types.category,
    ROUND(
        SUM(pizzas.price * order_details.quantity) /
        (
            SELECT SUM(pizzas.price * order_details.quantity)
            FROM pizzas
            INNER JOIN order_details
                ON pizzas.pizza_id = order_details.pizza_id
        ) * 100,
        2
    ) AS revenue_percentage
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue_percentage DESC;


-- # Q12. Analyze the cumulative revenue generated over time.
SELECT
    order_date,
    revenue,
    SUM(revenue) OVER (ORDER BY order_date) AS cum_revenue
FROM (
    SELECT
        orders.order_date,
        SUM(pizzas.price * order_details.quantity) AS revenue
    FROM order_details
    JOIN pizzas
        ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders
        ON order_details.order_id = orders.order_id
    GROUP BY orders.order_date
) AS sales;


-- # Q13. Determine the top 3 pizza types by revenue within each pizza category.
SELECT
    category,
    name,
    revenue
FROM (
    SELECT
        category,
        name,
        revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS rn
    FROM (
        SELECT
            pizza_types.category,
            pizza_types.name,
            SUM(order_details.quantity * pizzas.price) AS revenue
        FROM pizza_types
        JOIN pizzas
            ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN order_details
            ON order_details.pizza_id = pizzas.pizza_id
        GROUP BY pizza_types.category, pizza_types.name
    ) AS a
) AS b
WHERE rn <= 3;


-- END OF PROJECT SCRIPT

