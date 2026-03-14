# Paired-Book Online Bookstore Database

Setup Instructions

This repository contains SQL scripts and screenshots for a relational database used in a bookstore that sells **curated book pairs**. Each product sold by the store consists of:

* one **known book**
* one **mystery book**
* both connected through a **pairing category**

The database follows **normalized relational design principles (up to Third Normal Form)** to ensure data integrity, avoid redundancy, and support analytical queries.

---

# Project Structure

```
anlytcs-103-assignments-2/
 ├─ part-a/
 │   ├─ database-ddl.sql
 │   ├─ database-ddl-screenshot.jpg
 │   ├─ database-dml.sql
 │   ├─ database-dml-before-insert-screenshot.jpg
 │   ├─ database-dml-after-insert-screenshot.jpg
 │   ├─ database-dml-before-update-screenshot.jpg
 │   ├─ database-dml-after-update-screenshot.jpg
 │   ├─ database-dml-before-delete-screenshot.jpg
 │   ├─ database-dml-after-delete-screenshot.jpg
 │   ├─ seed.sql
 │   └─ seed-screenshot.jpg
 │
 ├─ part-b/
 │   ├─ required-queries.sql
 │   ├─ required-query-1.jpg
 │   ├─ required-query-2.jpg
 │   ├─ required-query-3.jpg
 │   ├─ business-questions.sql
 │   ├─ business-question-1.jpg
 │   ├─ business-question-2.jpg
 │   └─ business-question-3.jpg
 │
 └─ part-c/
     └─ Reflection.pdf
```

---

# Requirements

To run this database locally you will need:

* **MySQL Server 8.0 or later**
* A SQL client such as:

  * MySQL Workbench (recommended)
  * DBeaver
  * DataGrip
  * TablePlus
  * MySQL CLI

---

# Database Setup

Follow the steps below to create and populate the database.

---

## 1. Open your SQL client

Open **MySQL Workbench** or another SQL client and connect to your MySQL server.

Example using CLI:

```bash
mysql -u root -p
```

Enter your password when prompted.

---

## 2. Create the database and tables

Run the **DDL script** located at:

```
anlytcs-103-assignments-2/part-a/database-ddl.sql
```

This script performs the following actions:

* Creates the bookstore database
* Defines all tables
* Adds primary keys
* Adds foreign key constraints

Tables created:

* `customer`
* `author`
* `pairing_category`
* `book`
* `book_author`
* `book_pair`
* `orders`
* `order_item`

After running the script, verify that the tables were created successfully.

A screenshot confirming table creation is included:

```
anlytcs-103-assignments-2/part-a/database-ddl-screenshot.jpg
```

---

## 3. Populate the database with sample data

Run the seed script:

```
anlytcs-103-assignments-2/part-a/seed.sql
```

This script inserts sample data into the tables including:

* customer
* author
* book
* pairing_category
* book_pairing
* orders
* order_item

A screenshot of the successful insert operations is provided:

```
anlytcs-103-assignments-2/part-a/seed-screenshot.jpg
```

---

# Running Data Modification Queries

The file:

```
anlytcs-103-assignments-2/part-a/database-dml.sql
```

contains examples of:

* **INSERT**
* **UPDATE**
* **DELETE**

operations required for the assignment.

Each modification includes:

1. a query showing the row **before the change**
2. the **modification query**
3. a query showing the **result after the change**

Screenshots demonstrating the results are included in the same directory.

Examples:

```
database-dml-before-insert-screenshot.jpg
database-dml-after-insert-screenshot.jpg
database-dml-before-update-screenshot.jpg
database-dml-after-update-screenshot.jpg
database-dml-before-delete-screenshot.jpg
database-dml-after-delete-screenshot.jpg
```

---

# Running Analytical Queries

The analytical queries are located in:

```
anlytcs-103-assignments-2/part-b/required-queries.sql
```

These queries answer the required assignment questions:

1. Display books above a specified price
2. Count the total orders per customer
3. Retrieve books with their authors

Screenshots of the results:

```
required-query-1.jpg
required-query-2.jpg
required-query-3.jpg
```

---

# Business Questions

Additional business-analysis queries are included in:

```
anlytcs-103-assignments-2/part-b/business-questions.sql
```

These queries answer practical questions such as:

* identifying the most popular book pairs
* identifying customers who purchased specific categories
* estimating customer revenue

Screenshots of these results:

```
business-question-1.jpg
business-question-2.jpg
business-question-3.jpg
```

---

# Reflection

The written reflection required for the assignment is included in:

```
anlytcs-103-assignments-2/part-c/Reflection.pdf
```

This document explains:

* troubleshooting during query development
* the benefits of database normalization
* potential problems caused by poor schema design

---

# Notes

* The database design follows **Third Normal Form (3NF)**.
* Relationships are enforced through **foreign key constraints**.
* The schema supports a bookstore model where the primary product is a **curated pair of books** rather than individual titles.

---

# How to Reset the Database

If you want to recreate the database from scratch:

1. Drop the database
2. Run the DDL script again
3. Re-run the seed script

Example:

```sql
DROP DATABASE paired_bookstore;
SOURCE anlytcs-103-assignments-2/part-a/database-ddl.sql;
SOURCE anlytcs-103-assignments-2/part-a/seed.sql;
```
