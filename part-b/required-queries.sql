-- Query 1. Display all books priced above a specified amount
SELECT
    b.book_id,
    b.title,
    b.price
FROM book AS b
WHERE b.price > 16.00
ORDER BY b.price DESC, b.title ASC;

-- Query 2. Show the total number of orders placed by each customer, including customers with zero orders
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM customer AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_orders DESC, c.name ASC;

-- Query 3. Retrieve book titles along with their corresponding author names
SELECT
    b.book_id,
    b.title,
    a.author_name
FROM book AS b
INNER JOIN book_author AS ba
    ON b.book_id = ba.book_id
INNER JOIN author AS a
    ON ba.author_id = a.author_id
ORDER BY b.title ASC, a.author_name ASC;

