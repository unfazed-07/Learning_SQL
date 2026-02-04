CREATE TABLE orders (
    order_id INT,
    customer_name TEXT,
    order_date DATE,
    amount INT,
    status TEXT
);

INSERT INTO orders (order_id, customer_name, order_date, amount, status)
VALUES
(1,  'Ravi',   '2024-01-05',  3500, 'COMPLETED'),
(2,  'Neha',   '2024-01-07',  2200, 'PENDING'),
(3,  'Amit',   '2024-01-10',  8000, 'COMPLETED'),
(4,  'Pooja',  '2024-01-12',  3000, 'CANCELLED'),
(5,  'Karan',  '2024-01-15',  6500, 'COMPLETED'),
(6,  'Sneha',  '2024-01-18',  1200, 'FAILED'),
(7,  'Rahul',  '2024-01-20',  9000, 'COMPLETED'),
(8,  'Anita',  '2024-01-22',  2700, 'PENDING'),
(9,  'Vikas',  '2024-01-25',  5100, 'FAILED'),
(10, 'Meena',  '2024-01-28',  3000, 'CANCELLED'),
(11, 'Arjun',  '2024-02-01',  7600, 'COMPLETED');

CREATE VIEW completed_task AS
SELECT order_id, customer_name, order_date, amount FROM orders
WHERE status = 'COMPLETED';

Select * From orders;
Select *From completed_task;

SELECT * FROM completed_task
WHERE amount>4000;