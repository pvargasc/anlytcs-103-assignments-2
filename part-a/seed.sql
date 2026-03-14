USE paired_bookstore;

INSERT INTO customer (name, email) VALUES
('Alice Johnson', 'alice.johnson@email.com'),
('Brian Smith', 'brian.smith@email.com'),
('Carla Reyes', 'carla.reyes@email.com'),
('David Chen', 'david.chen@email.com'),
('Elena Martinez', 'elena.martinez@email.com');

INSERT INTO author (author_name) VALUES
('George Orwell'),
('Aldous Huxley'),
('Ernest Hemingway'),
('F. Scott Fitzgerald'),
('Mary Shelley'),
('Bram Stoker'),
('Jane Austen'),
('Charlotte Brontë');

INSERT INTO pairing_category (category_name, category_description) VALUES
('Dystopian Classics', 'Pairs books that explore oppressive or speculative societies.'),
('Psychological Depth', 'Pairs books with intense character psychology and emotional tension.'),
('Gothic Literature', 'Pairs dark, eerie, and mysterious works.'),
('Romantic Realism', 'Pairs emotionally rich and socially grounded narratives.');

INSERT INTO book (title, price) VALUES
('1984', 18.99),
('Brave New World', 17.50),
('The Old Man and the Sea', 14.25),
('The Great Gatsby', 16.75),
('Frankenstein', 15.50),
('Dracula', 19.25),
('Pride and Prejudice', 13.99),
('Jane Eyre', 15.99);

INSERT INTO book_author (author_id, book_id) VALUES
(1, 1), -- George Orwell -> 1984
(2, 2), -- Aldous Huxley -> Brave New World
(3, 3), -- Ernest Hemingway -> The Old Man and the Sea
(4, 4), -- F. Scott Fitzgerald -> The Great Gatsby
(5, 5), -- Mary Shelley -> Frankenstein
(6, 6), -- Bram Stoker -> Dracula
(7, 7), -- Jane Austen -> Pride and Prejudice
(8, 8); -- Charlotte Brontë -> Jane Eyre

INSERT INTO book_pair (known_book_id, mystery_book_id, pairing_category_id) VALUES
(1, 2, 1), -- 1984 + Brave New World
(3, 4, 2), -- Old Man and the Sea + Gatsby
(5, 6, 3), -- Frankenstein + Dracula
(7, 8, 4); -- Pride and Prejudice + Jane Eyre

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-03-01'),
(1, '2026-03-05'),
(2, '2026-03-02'),
(4, '2026-03-06');

INSERT INTO order_item (order_id, book_pair_id, quantity) VALUES
(1, 1, 1),
(1, 3, 1),
(2, 4, 2),
(3, 2, 1),
(4, 1, 1);
