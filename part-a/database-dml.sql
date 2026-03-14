-- 1. INSERT one new customer
INSERT INTO customer (name, email)
VALUES ('Fatima Lopez', 'fatima.lopez@email.com');

SELECT *
FROM customer
ORDER BY customer_id;

-- 2. UPDATE the price of one existing book
UPDATE book
SET price = 20.99
WHERE book_id = 6;

SELECT book_id, title, price
FROM book
WHERE book_id = 6;

-- 3. DELETE one order item
DELETE FROM order_item
WHERE order_item_id = 4;

SELECT *
FROM order_item
WHERE order_item_id = 4;
