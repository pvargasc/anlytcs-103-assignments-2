DROP DATABASE IF EXISTS paired_bookstore;

CREATE DATABASE paired_bookstore;
USE paired_bookstore;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE author (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(150) NOT NULL
);

CREATE TABLE pairing_category (
    pairing_category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    category_description VARCHAR(255) NOT NULL
);

CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE book_author (
    book_author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_id INT NOT NULL,
    book_id INT NOT NULL,
    CONSTRAINT fk_book_author_author
        FOREIGN KEY (author_id) REFERENCES author(author_id),
    CONSTRAINT fk_book_author_book
        FOREIGN KEY (book_id) REFERENCES book(book_id),
    CONSTRAINT uq_book_author UNIQUE (author_id, book_id)
);

CREATE TABLE book_pair (
    book_pair_id INT PRIMARY KEY AUTO_INCREMENT,
    known_book_id INT NOT NULL,
    mystery_book_id INT NOT NULL,
    pairing_category_id INT NOT NULL,
    CONSTRAINT fk_book_pairs_known
        FOREIGN KEY (known_book_id) REFERENCES book(book_id),
    CONSTRAINT fk_book_pairs_mystery
        FOREIGN KEY (mystery_book_id) REFERENCES book(book_id),
    CONSTRAINT fk_book_pairs_category
        FOREIGN KEY (pairing_category_id) REFERENCES pairing_category(pairing_category_id),
    CONSTRAINT chk_different_books CHECK (known_book_id <> mystery_book_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
);

CREATE TABLE order_item (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    book_pair_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_order_items_pair
        FOREIGN KEY (book_pair_id) REFERENCES book_pair(book_pair_id)
);
