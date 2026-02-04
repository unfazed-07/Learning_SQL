CREATE TABLE people (
    person_id INTEGER,
    full_name TEXT,
    birth_date TEXT  -- stored as TEXT intentionally
);
INSERT INTO people VALUES
(1, 'Aman Verma', '1995-07-21'),
(2, 'Riya Sharma', '2001-03-05'),
(3, 'Kunal Mehta', '1998-01-15'),
(4, 'Sneha Patel', '2000-12-30'),
(5, 'Arjun Singh', '2000-07-21'),
(6, 'Neha Gupta', '2003-03-05');


Select * FROM people;

SELECT
person_id,full_name,
CASE
  WHEN AGE < 25 THEN 'Young'
  WHEN AGE BETWEEN 25 AND 30 THEN 'Adult'
  ELSE 'Senior'
    END AS Age_Group,
    STRFTIME('%Y', birth_date) AS YEAR,
    STRFTIME('%m', birth_date) AS MONTH,
    STRFTIME('%d', birth_date) AS DAY,
    AGE
FROM (
SELECT
person_id,full_name,birth_date,
CAST(STRFTIME('%Y', 'now') AS INTEGER) - CAST(STRFTIME('%Y', birth_date) AS INTEGER) AS AGE
FROM people)
ORDER BY YEAR DESC, MONTH DESC, DAY DESC;
