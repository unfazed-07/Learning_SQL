CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);



INSERT INTO customers VALUES
(1, ' alice ', ' SMITH ', 'ALICE@gmail.com', ' new york '),
(2, 'Bob', 'johnson', 'bob@Yahoo.Com', 'london'),
(3, '  carol', 'Brown', 'carol@company.com', 'NEW YORK'),
(4, 'Dave', 'MILLER', 'dave@company.com', 'paris');



SELECT * FROM customers;

SELECT UPPER(TRIM(first_name)||' '||TRIM(last_name)) AS Full_Name, 
LOWER(email) AS Email,
substr(email, INSTR(email, '@')+1) AS Email_Domain,
 LOWER(TRIM(city)) AS City FROM customers;
