CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    referred_by INT,
    FOREIGN KEY (referred_by) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, name, referred_by) VALUES
(1, 'Ayaan', NULL),
(2, 'Riya', 1),
(3, 'Kunal', 1),
(4, 'Meera', 2),
(5, 'Arjun', 2);

SELECT * FROM customers;

SELECT a.name, count(b.customer_id)
FROM customers a LEFT JOIN customers b 
ON a.customer_id = b.referred_by
GROUP BY a.name;