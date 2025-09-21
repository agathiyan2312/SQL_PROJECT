create database project;
use project;



CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    ingredients TEXT
);

CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50),
    size VARCHAR(5),
    price DECIMAL(5,2),
    FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
);



CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    date DATE,
    time TIME
);


CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    pizza_id VARCHAR(50),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

-- Basic
-- Retrieve the total number of orders placed.

SELECT COUNT(*) AS total_orders
FROM Orders;

-- Calculate the total revenue generated from pizza sales

SELECT 
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id;
    
-- Identify the highest-priced pizza.
SELECT 
    p.pizza_id,
    pt.name AS pizza_name,
    p.price
FROM pizzas p
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;

-- Identify the most common pizza size ordered.
SELECT 
    (SELECT size FROM pizzas p WHERE p.pizza_id = od.pizza_id) AS size,
    SUM(od.quantity) AS total_ordered
FROM order_details od
GROUP BY size
ORDER BY total_ordered DESC
LIMIT 1;






-- List the top 5 most ordered pizza types along with their quantities.
SELECT pt.name AS pizza_type, 
       SUM(od.quantity) AS total_ordered
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_ordered DESC
LIMIT 5;



-- Intermediate:
-- Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT pt.category, 
       SUM(od.quantity) AS total_ordered
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_ordered DESC;

-- Determine the distribution of orders by hour of the day.
SELECT HOUR(o.time) AS order_hour,
       COUNT(o.order_id) AS total_orders
FROM orders o
GROUP BY HOUR(o.time)
ORDER BY order_hour;

-- Join relevant tables to find the category-wise distribution of pizzas.
SELECT pt.category, 
       COUNT(p.pizza_id) AS total_pizzas
FROM pizzas p
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_pizzas DESC;

-- Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT o.date,
       SUM(od.quantity) AS total_pizzas,
       ROUND(AVG(SUM(od.quantity)) OVER(), 2) AS avg_pizzas_per_day
FROM orders o
JOIN order_details od 
    ON o.order_id = od.order_id
GROUP BY o.date
ORDER BY o.date;

-- Determine the top 3 most ordered pizza types based on revenue.
SELECT pt.name AS pizza_type,
       ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_revenue DESC
LIMIT 3;





--hello this is a comment 







    
    



