CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_code VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, ' alice ', ' SMITH ', 'ALICE@gmail.com', ' new york '),
(2, 'Bob', 'johnson', 'bob@Yahoo.Com', 'london'),
(3, '  carol', 'Brown', 'carol@company.com', 'NEW YORK'),
(4, 'Dave', 'MILLER', 'dave@company.com', 'paris');

INSERT INTO orders VALUES
(101, 1, ' ab-123 '),
(102, 2, 'AB-123'),
(103, 3, ' xy-999 '),
(104, 1, 'XY-999');

SELECT * FROM customers;
SELECT * FROM orders;

SELECT UPPER(TRIM(first_name)||' '||TRIM(last_name)) AS Full_Name, 
LOWER(email) AS Email,
substr(email, INSTR(email, '@')+1) AS Email_Domain,
 TRIM(city) AS City FROM customers;
