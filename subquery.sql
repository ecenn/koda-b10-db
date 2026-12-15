-- DDL-1 --
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

INSERT INTO products (product_name, price)
VALUES ('Laptop', 1000), ('Mouse', 50), ('Keyboard', 200);

-- CASE: product dengan harga lebih tinggi dari rata-rata
SELECT product_name FROM products
WHERE price > (SELECT AVG(price) FROM products);

----------------------------------------------------------------------------------------------------

-- DDL-2 --
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    amount INT NOT NULL CHECK (amount > 0)
);

INSERT INTO transactions(customer_id, amount)
VALUES (101,500), (101, 300), (102, 150);

-- CASE: pelanggan dengan transaksi lebih besar sama dengan dari rata-rata transaksinya sendiri
SELECT t.customer_id, t.amount
FROM transactions t
JOIN (SELECT customer_id, AVG(amount) AS "avg" FROM transactions GROUP BY customer_id) recap
    ON recap.customer_id = t.customer_id
WHERE t.amount >= recap.avg;

----------------------------------------------------------------------------------------------------

-- CTE-1 --
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_per_unit FLOAT NOT NULL CHECK (price_per_unit > 0.00),
    sale_date TIMESTAMP NOT NULL
);

INSERT INTO sales (customer_id, product, quantity, price_per_unit, sale_date)
VALUES
    (101, 'Keyboard', 2, 25.00, '2024-04-01'),
    (102, 'Mouse', 1, 15.00, '2024-04-01'),
    (101, 'Monitor', 1, 200.00, '2024-04-02'),
    (103, 'Keyboard', 1, 25.00, '2024-04-02'),
    (101, 'Mouse', 3, 15.00, '2024-04-03');

-- CASE: customer yang membeli keyboard dengan total harga pembelian keyboard > 30
WITH customer_keyboard AS (
    SELECT customer_id, quantity * price_per_unit AS checkout
    FROM sales
    WHERE product = 'Keyboard'
)
SELECT customer_id AS customer_keyboard_over_30
FROM customer_keyboard
WHERE checkout > 30;

-- CASE: product yang hanya terjual 1 kali beserta pembelinya
WITH sold_one AS (
    SELECT product, COUNT(product) AS sold_only_one
    FROM sales
    GROUP BY product
)
SELECT so.product, s.customer_id AS customer
FROM sold_one so
JOIN sales s ON so.product = s.product
WHERE sold_only_one = 1

----------------------------------------------------------------------------------------------------

-- CTE-2 --
CREATE TABLE new_products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

CREATE TABLE new_sales (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES new_products(id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO new_products (name, price)
VALUES ('Laptop', 1000), ('Phone', 600), ('Tablet', 400);

INSERT INTO new_sales (product_id, quantity)
VALUES (1, 5), (2, 10), (3, 7), (1, 3);

-- CASE: total penjualan masing-masing product yang minimal terjual 7 unit
WITH seven_unit_sales AS (
    SELECT p.name, s.quantity, p.price
    FROM new_sales s
    JOIN new_products p ON s.product_id = p.id
    WHERE s.quantity >= 7
)
SELECT name AS product, quantity AS unit_sold, price AS price_per_unit, quantity * price AS total_sales
FROM seven_unit_sales