-- ============================================================
--  BookStore SQL Database
--  SQL Server Version
--  Task 1 — Full Solution
-- ============================================================


-- ============================================================
--  TASK 1: Schema Design
-- ============================================================

CREATE DATABASE bookstore;
GO

USE bookstore;
GO

-- 1. Categories
CREATE TABLE categories (
    category_id   INT PRIMARY KEY IDENTITY(1,1),
    category_name VARCHAR(50) NOT NULL
);
GO

-- 2. Authors
CREATE TABLE authors (
    author_id  INT PRIMARY KEY IDENTITY(1,1),
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL
);
GO

-- 3. Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    city        VARCHAR(50)
);
GO

-- 4. Books
CREATE TABLE books (
    book_id     INT PRIMARY KEY IDENTITY(1,1),
    title       VARCHAR(200) NOT NULL,
    price       DECIMAL(8,2) NOT NULL CHECK (price > 0),
    stock       INT          NOT NULL DEFAULT 0 CHECK (stock >= 0),
    author_id   INT NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (author_id)   REFERENCES authors(author_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
GO

-- 5. Orders
CREATE TABLE orders (
    order_id    INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT  NOT NULL,
    order_date  DATE NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
GO

-- 6. Order Items
CREATE TABLE order_items (
    item_id       INT          PRIMARY KEY IDENTITY(1,1),
    order_id      INT          NOT NULL,
    book_id       INT          NOT NULL,
    quantity      INT          NOT NULL CHECK (quantity > 0),
    price_at_time DECIMAL(8,2) NOT NULL CHECK (price_at_time > 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (book_id)  REFERENCES books(book_id)
);
GO


-- ============================================================
--  TASK 2: Sample Data
-- ============================================================

INSERT INTO categories (category_name) VALUES
('Fiction'),('Science'),('History'),('Technology'),
('Self-Help'),('Biography'),('Mystery'),('Fantasy');

INSERT INTO authors (first_name, last_name) VALUES
('George',  'Orwell'),
('Stephen', 'Hawking'),
('Yuval',   'Harari'),
('Robert',  'Martin'),
('Dale',    'Carnegie'),
('Agatha',  'Christie'),
('J.K.',    'Rowling'),
('Mark',    'Twain'),
('Isaac',   'Asimov'),
('Malcolm', 'Gladwell');

INSERT INTO books (title, price, stock, author_id, category_id) VALUES
('1984',                       12.99, 50,  1, 1),
('Animal Farm',                 9.99, 30,  1, 1),
('A Brief History of Time',    15.99, 20,  2, 2),
('Sapiens',                    14.99, 35,  3, 3),
('Homo Deus',                  13.99, 25,  3, 3),
('Clean Code',                 39.99, 15,  4, 4),
('The Pragmatic Programmer',   35.99, 10,  4, 4),
('How to Win Friends',         11.99, 40,  5, 5),
('Murder on the Orient',       10.99, 45,  6, 7),
('And Then There Were None',   10.99, 45,  6, 7),
('Harry Potter 1',             19.99, 60,  7, 8),
('Harry Potter 2',             19.99, 55,  7, 8),
('Adventures of Tom Sawyer',    8.99, 20,  8, 1),
('Foundation',                 13.99, 30,  9, 2),
('Outliers',                   12.99, 25, 10, 5),
('The Tipping Point',          11.99, 20, 10, 5),
('Blink',                      11.99, 15, 10, 5),
('Nexus',                      18.99,  5,  3, 3),
('The Mysterious Affair',      10.99, 40,  6, 7),
('I Robot',                    13.99, 22,  9, 2);

INSERT INTO customers (first_name, last_name, email, city) VALUES
('Ahmed',   'Hassan',  'ahmed.hassan@email.com', 'Cairo'),
('Sara',    'Ali',     'sara.ali@email.com',      'Cairo'),
('Mohamed', 'Khaled',  'mohamed.k@email.com',     'Alexandria'),
('Nour',    'Ibrahim', 'nour.ibrahim@email.com',  'Cairo'),
('Omar',    'Farouk',  'omar.farouk@email.com',   'Giza'),
('Layla',   'Mostafa', 'layla.m@email.com',       'Alexandria'),
('Youssef', 'Samy',    'youssef.s@email.com',     'Cairo'),
('Hana',    'Tarek',   'hana.t@email.com',        'Giza'),
('Karim',   'Nasser',  'karim.n@email.com',       'Cairo'),
('Dina',    'Wahid',   'dina.w@email.com',        'Alexandria'),
('Tamer',   'Saeed',   'tamer.s@email.com',       'Cairo'),
('Rania',   'Fathy',   'rania.f@email.com',       'Giza'),
-- No orders (for Task 11)
('Mona',    'Adel',    'mona.a@email.com',        'Cairo'),
('Khaled',  'Magdy',   'khaled.m@email.com',      'Alexandria');

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-01-15'),(2, '2024-01-22'),(3, '2024-02-05'),(4, '2024-02-14'),
(5, '2024-02-28'),(1, '2024-03-10'),(6, '2024-03-15'),(7, '2024-03-20'),
(8, '2024-04-01'),(9, '2024-04-10'),(2, '2024-04-18'),(10,'2024-05-05'),
(11,'2024-05-12'),(1, '2024-05-20'),(12,'2024-06-01'),(3, '2024-06-15'),
(4, '2024-07-04'),(7, '2024-07-19'),(9, '2024-08-08'),(5, '2024-08-25');

INSERT INTO order_items (order_id, book_id, quantity, price_at_time) VALUES
(1, 1, 2,12.99),(1, 11,1,19.99),(2, 6, 1,39.99),(2, 7, 1,35.99),
(3, 4, 1,14.99),(3, 5, 1,13.99),(4, 11,2,19.99),(4, 12,1,19.99),
(5, 8, 1,11.99),(5, 15,1,12.99),(6, 6, 1,39.99),(6, 14,2,13.99),
(7, 9, 3,10.99),(8, 3, 1,15.99),(8, 20,1,13.99),(9, 11,1,19.99),
(9, 12,2,19.99),(10,1, 1,12.99),(10,2, 1, 9.99),(11,4, 1,14.99),
(11,18,1,18.99),(12,8, 2,11.99),(12,16,1,11.99),(13,6, 1,39.99),
(14,11,3,19.99),(14,13,1, 8.99),(15,10,2,10.99),(15,19,1,10.99),
(16,7, 1,35.99),(16,6, 1,39.99),(17,5, 1,13.99),(17,14,1,13.99),
(18,3, 1,15.99),(18,20,2,13.99),(19,1, 2,12.99),(19,15,1,12.99),
(20,9, 1,10.99),(20,10,1,10.99);
GO


-- ============================================================
--  TASK 3: List all books sorted by price (highest to lowest)
-- ============================================================

SELECT title, price
FROM books
ORDER BY price DESC;
GO


-- ============================================================
--  TASK 4: Book titles in UPPERCASE and author names in lowercase
-- ============================================================

SELECT
    UPPER(b.title)                                AS book_title,
    LOWER(CONCAT(a.first_name, ' ', a.last_name)) AS author_name
FROM books b
JOIN authors a ON b.author_id = a.author_id;
GO


-- ============================================================
--  TASK 5: Every book with its category and author
-- ============================================================

SELECT
    b.title                                   AS book_title,
    c.category_name                           AS category,
    CONCAT(a.first_name, ' ', a.last_name)    AS author
FROM books b
JOIN categories c ON b.category_id = c.category_id
JOIN authors    a ON b.author_id   = a.author_id
ORDER BY b.title;
GO


-- ============================================================
--  TASK 6: Every customer with the number of purchases
-- ============================================================

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id)                       AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_orders DESC;
GO


-- ============================================================
--  TASK 7: Top 5 best-selling books
-- ============================================================

SELECT TOP 5
    b.title          AS book_title,
    SUM(oi.quantity) AS total_sold
FROM books b
JOIN order_items oi ON b.book_id = oi.book_id
GROUP BY b.book_id, b.title
ORDER BY total_sold DESC;
GO


-- ============================================================
--  TASK 8: City with the highest number of customers
-- ============================================================

SELECT TOP 1
    city,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;
GO


-- ============================================================
--  TASK 9: Categories that have more than 5 books
-- ============================================================

SELECT
    c.category_name  AS category,
    COUNT(b.book_id) AS total_books
FROM categories c
JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(b.book_id) > 5
ORDER BY total_books DESC;
GO


-- ============================================================
--  TASK 10: Books that cost more than the average price
-- ============================================================

SELECT title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC;
GO


-- ============================================================
--  TASK 11: Customers who have never made a purchase
-- ============================================================

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT DISTINCT customer_id FROM orders
)
ORDER BY customer_name;
GO


-- ============================================================
--  TASK 12: Total revenue for each month
-- ============================================================

SELECT
    YEAR(o.order_date)                        AS year,
    MONTH(o.order_date)                       AS month_number,
    DATENAME(MONTH, o.order_date)             AS month_name,
    SUM(oi.quantity * oi.price_at_time)       AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date),
    DATENAME(MONTH, o.order_date)
ORDER BY year, month_number;
GO


-- ============================================================
--  TASK 13: View — book title, category, author, price
-- ============================================================

CREATE VIEW view_book_details AS
SELECT
    b.book_id,
    b.title                                   AS book_title,
    c.category_name                           AS category,
    CONCAT(a.first_name, ' ', a.last_name)    AS author,
    b.price
FROM books b
JOIN categories c ON b.category_id = c.category_id
JOIN authors    a ON b.author_id   = a.author_id;
GO

-- Usage:
-- SELECT * FROM view_book_details;
-- SELECT * FROM view_book_details WHERE category = 'Fiction' ORDER BY price DESC;


-- ============================================================
--  TASK 14: Stored Procedure — purchases of a given customer
-- ============================================================

CREATE PROCEDURE GetCustomerPurchases
    @p_customer_id INT
AS
BEGIN
    -- All order details
    SELECT
        o.order_id,
        o.order_date,
        b.title                          AS book_title,
        oi.quantity,
        oi.price_at_time,
        (oi.quantity * oi.price_at_time) AS item_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN books b        ON oi.book_id = b.book_id
    WHERE o.customer_id = @p_customer_id
    ORDER BY o.order_date;

    -- Grand total
    SELECT SUM(oi.quantity * oi.price_at_time) AS grand_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = @p_customer_id;
END;
GO

-- Usage:
-- EXEC GetCustomerPurchases 1;   -- Ahmed
-- EXEC GetCustomerPurchases 2;   -- Sara
