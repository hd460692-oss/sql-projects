-- PROJECT 1: FOOD DELIVERY DATABASE - SQL SERVER
CREATE DATABASE delivery;
GO
USE delivery;
GO

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(30)
);

CREATE TABLE restaurants (
  restaurant_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(30)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  restaurant_id INT,
  amount INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO customers VALUES
(1,'Harsh','Gorakhpur'),
(2,'Rahul','Noida'),
(3,'Priya','Gorakhpur'),
(4,'Aman','Delhi');

INSERT INTO restaurants VALUES
(1,'Biryani House','Gorakhpur'),
(2,'Pizza Point','Noida'),
(3,'Sharma Dhaba','Gorakhpur');

INSERT INTO orders VALUES
(101,1,1,350,'2026-12-01'),
(102,1,3,200,'2026-12-02'),
(103,2,2,500,'2026-12-01'),
(104,3,1,400,'2026-12-03'),
(105,4,2,600,'2026-12-03'),
(106,3,3,150,'2026-12-04');

-- Q1: Har customer ne total kitna kharch kiya?
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name ORDER BY total_spent DESC;

-- Q2: Sabse zyada order wala restaurant? - YAHI FIX HAI
SELECT TOP 1 r.name, COUNT(o.order_id) AS total_orders
FROM restaurants r JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name ORDER BY total_orders DESC;

-- Q3: 300 se zyada kharch wale customer
SELECT customer_id, SUM(amount) AS total
FROM orders GROUP BY customer_id HAVING SUM(amount) > 300;

-- Q4: Amount ke hisab se Rank
SELECT c.name, o.amount,
RANK() OVER (ORDER BY o.amount DESC) AS rank_no
FROM customers c JOIN orders o ON c.customer_id = o.customer_id;
select*from customers;
