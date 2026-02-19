CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signup_date` date DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
 ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  );

INSERT INTO customers (name, email, city, signup_date)  
  VALUES('Ahmed Ali', 'ahmed@gmail.com', 'Riyadh', '2026-01-01'), ('Sara Saleh', 'sara@gmail.com', 'Jeddah', '2026-01-05'),
  ('Fahad Khan', 'fahad@gmail.com', 'Dammam', '2026-01-10');

CREATE TABLE products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  product_name VARCHAR(100),
  price DECIMAL(10,2), 
  category VARCHAR(50)
  );

INSERT INTO products (product_name, price, category) 
  VALUES('Coffee', 5.00, 'Beverage'), ('Latte', 6.50, 'Beverage'), ('Cappuccino', 6.00, 'Beverage'), ('Croissant', 3.50, 'Snack');

CREATE TABLE orders (     
  order_id INT PRIMARY KEY AUTO_INCREMENT, 
  customer_id INT,   
  order_date DATE,  
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
  );

  INSERT INTO orders (customer_id, order_date)
    VALUES(1, '2026-02-01'), (2, '2026-02-02'), (1, '2026-02-03'), (3, '2026-02-03');

CREATE TABLE order_items ( 
  order_item_id INT PRIMARY KEY AUTO_INCREMENT,  
  order_id INT,   
  product_id INT,  
  quantity INT,   
  FOREIGN KEY (order_id) REFERENCES orders(order_id),  
  FOREIGN KEY (product_id) REFERENCES products(product_id)
  );

INSERT INTO order_items (order_id, product_id, quantity) 
  VALUES(1, 1, 2),(1, 4, 1),(2, 2, 1),(3, 3, 2),(4, 1, 1),(4, 4, 2);


USE ecommerce_db;
SELECT 
orders.order_id,
customers.name AS customer_name,
products.product_name,
order_items.quantity,
orders.order_date
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
INNER JOIN order_items ON orders.order_id = order_items.order_id
INNER JOIN products ON order_items.product_id = products.product_id;
