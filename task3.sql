CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);

INSERT INTO users VALUES
(1, 'Rahul Sharma', 'rahul@example.com', '9876543210'),
(2, 'Priya Singh', 'priya@example.com', '9988776655'),
(3, 'Amit Verma', 'amit@example.com', '9123456780'),
(4, 'Neha Patil', 'neha@example.com', '9001122334');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(101, 'iPhone 14', 'Mobile', 70000),
(102, 'Samsung Galaxy S22', 'Mobile', 60000),
(103, 'Logitech Mouse', 'Electronics', 1200),
(104, 'Sony Headphones', 'Audio', 3500),
(105, 'MacBook Air', 'Laptop', 90000);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO orders VALUES
(1001, 1, '2024-01-05', 71200, 'Completed'),
(1002, 2, '2024-01-06', 60000, 'Completed'),
(1003, 1, '2024-01-10', 3500, 'Completed'),
(1004, 3, '2024-01-12', 91200, 'Pending'),
(1005, 4, '2024-01-12', 1200, 'Completed');


CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 70000),
(2, 1001, 103, 1, 1200),
(3, 1002, 102, 1, 60000),
(4, 1003, 104, 1, 3500),
(5, 1004, 105, 1, 90000),
(6, 1005, 103, 1, 1200);

SELECT * FROM orders WHERE order_status = 'Completed';

SELECT user_id, SUM(total_amount) AS total_spent FROM orders GROUP BY user_id HAVING SUM(total_amount) > 1000;

SELECT o.order_id, u.name, o.total_amount FROM orders o INNER JOIN users u ON o.user_id = u.user_id;

SELECT u.name, o.order_id FROM users u LEFT JOIN orders o ON u.user_id = o.user_id;

SELECT u.name, o.order_id FROM users u RIGHT JOIN orders o ON u.user_id = o.user_id;

SELECT user_id, SUM(total_amount) AS revenue FROM orders GROUP BY user_id;

SELECT AVG(revenue) AS average_revenue_per_user
FROM (
    SELECT user_id, SUM(total_amount) AS revenue
    FROM orders
    GROUP BY user_id
) AS t;

SELECT *
FROM users
WHERE user_id IN (
    SELECT user_id FROM orders WHERE total_amount > 500
);

CREATE INDEX idx_user_id ON orders(user_id);

SELECT name, email FROM users;

SELECT u.name, o.total_amount FROM orders o
JOIN users u ON o.user_id = u.user_id
WHERE o.total_amount > 500;

CREATE VIEW user_purchase_summary AS
SELECT u.user_id, u.name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name;

SELECT * FROM user_purchase_summary
WHERE total_spent > 2000;

SELECT user_id,
       COALESCE(discount, 0) AS discount_applied
FROM orders;

SELECT *
FROM users
WHERE phone IS NOT NULL;

SELECT product_id, product_name, price
FROM products
ORDER BY price DESC;

 SELECT o.order_id, p.product_name, oi.quantity, oi.price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id;

SELECT u.name, SUM(o.total_amount) AS total_spent
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_spent DESC;

SELECT name
FROM users
WHERE user_id IN (
    SELECT user_id
    FROM orders
    GROUP BY user_id
    HAVING SUM(total_amount) >
        (SELECT AVG(total_amount) FROM orders)
);

CREATE VIEW high_value_customers AS
SELECT u.user_id, u.name, SUM(o.total_amount) AS total_spent
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id
HAVING total_spent > 5000;

