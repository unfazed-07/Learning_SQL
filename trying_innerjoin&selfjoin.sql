CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Ayaan', 'Delhi'),
(2, 'Riya', 'Mumbai'),
(3, 'Kunal', 'Delhi'),
(4, 'Meera', 'Bangalore');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price INT
);

INSERT INTO products (product_id, product_name, price) VALUES
(1001, 'Laptop', 60000),
(1002, 'Mouse', 1500),
(1003, 'Keyboard', 3000);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO orders (order_id, customer_id, product_id, quantity) VALUES
(101, 1, 1001, 2),
(102, 1, 1002, 1),
(103, 2, 1001, 1),
(104, 3, 1003, 5);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

SELECT  name, product_name, quantity
FROM orders AS o INNER JOIN products as p 
ON o.product_id = p.product_id
INNER JOIN customers as c ON
c.customer_id = o.customer_id;