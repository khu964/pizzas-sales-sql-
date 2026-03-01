-- Retrieve the total number of orders placed.
-- Select Count(*) as total_orders from orders;
-- Calculate the total revenue generated from pizza sales.
-- SELECT ROUND( SUM(order_details.quantity * pizzas.price)) AS total_revenue
-- FROM order_details JOIN pizzas ON pizzas.pizza_id = order_details.pizza_id;
-- Identify the highest-priced pizza.
 -- Select pizza_id , price from pizzas order by price desc limit 1;
-- Identify the most common pizza size ordered.
-- Select p.size,COUNT(od.order_details_id) AS total_orders
 -- FROM order_details od JOIN pizzas p ON od.pizza_id = p.pizza_id
-- group by p.size order by total_orders desc LIMIT 1;
-- List the top 5 most ordered pizza types along with their quantities.
-- select pt.name,sum(od.quantity) as total_quantity from order_details
-- od join pizzas p on od.pizza_id = p.pizza_id join pizza_types pt on p.pizza_type_id=
-- pt.pizza_type_id group by pt.name order by total_quantity desc limit 5;
-- Intermediate:
-- Join the necessary tables to find the total quantity of each pizza category ordered.(Is question me hume har pizza category (jaise Classic, Veggie, Chicken, Supreme) ki total ordered quantity nikalni hai.)
-- Iske liye 3 tables join karni hongi:
-- order_details → quantity ke liye
-- pizzas → pizza_type_id ke liye
-- pizza_types → category ke liye
-- select pt.category,sum(od.quantity) as total_quantity from order_details  od
--  join pizzas p on od.pizza_id = p.pizza_id join pizza_types pt 
-- on p.pizza_type_id = pt.pizza_type_id group by pt.category order by 
-- total_quantity desc;
-- Determine the distribution of orders by hour of the day.(Is question me hume dekhna hai ki din ke kis hour me kitne orders aaye — yani 0 se 23 hour tak har hour me total kitne orders hue.)Select extract(Hour from order_time) as order_hour,
-- SELECT EXTRACT(HOUR FROM order_time) AS order_hour,
  --     COUNT(order_id) AS total_orders
-- FROM orders
-- GROUP BY order_hour
-- ORDER BY order_hour;
-- Join relevant tables to find the category-wise distribution of pizzas.(Is question me hume category-wise distribution of pizzas nikalni hai.
-- Yani har category (Classic, Veggie, Chicken, Supreme) me kitne pizzas available hain.)
-- SELECT pt.category,
   --     COUNT(p.pizza_id) AS total_pizzas
-- FROM pizzas p
-- JOIN pizza_types pt
-- ON p.pizza_type_id = pt.pizza_type_id
-- GROUP BY pt.category
-- ORDER BY total_pizzas DESC;
-- select category,count(name) from pizza_types group by category;
-- Group the orders by date and calculate the average number of pizzas ordered per day.
-- Is question me hume:
-- 1️⃣ Orders ko date ke according group karna hai
-- 2️⃣ Har din total pizzas (quantity) calculate karni hai
-- 3️⃣ Fir un daily totals ka average nikalna hai
-- SELECT AVG(quantity)
-- FROM (
 --   SELECT orders.order_date,
    --       SUM(order_details.quantity) AS quantity
   -- FROM orders
  --  JOIN order_details
   -- ON orders.order_id = order_details.order_id
  --  GROUP BY orders.order_date
-- ) AS order_quantity;
-- Determine the top 3 most ordered pizza types based on revenue.
 -- SELECT pizza_types.name,
  --     SUM(order_details.quantity * pizzas.price) AS revenue
-- FROM pizza_types
-- JOIN pizzas 
-- ON pizzas.pizza_type_id = pizza_types.pizza_type_id
-- JOIN order_details 
-- on order_details.pizza_id = pizzas.pizza_id
-- GROUP BY pizza_types.name
-- ORDER BY revenue DESC
-- LIMIT 3;
-- Calculate the percentage contribution of each pizza type to total revenue.
-- Is question me hume har pizza type ka total revenue nikalna hai aur fir uska percentage contribution calculate karna hai total revenue me.
-- Percentage Contribution  = ( PIZZA REVENUE / TOTAL REVENUE ) * 1000
SELECT pt.category,
       SUM(od.quantity * p.price) AS revenue,
       ROUND(
           (SUM(od.quantity * p.price) /
           (SELECT SUM(order_details.quantity * pizzas.price)
            FROM order_details
            JOIN pizzas
            ON order_details.pizza_id = pizzas.pizza_id)
           ) * 100, 2
       ) AS percentage_contribution
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
ON od.pizza_id = p.pizza_id
GROUP BY pt.category
ORDER BY percentage_contribution DESC;
-- 🎯 Final Logic Simple Words Me
 -- Har category ka revenue nikala
-- Total revenue nikala
-- Category revenue ÷ Total revenue × 100
-- Percentage ko round kiya
-- Result ko descending order me sort kiya


	​



