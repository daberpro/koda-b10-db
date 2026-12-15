-- Latihan 1

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);


INSERT INTO products (product_name, price)
VALUES ('Laptop', 1000),
       ('Mouse', 50),
       ('Keyboard', 200);


SELECT product_name,
       price
FROM products
WHERE price >
        (SELECT AVG(price)
         FROM products);


UPDATE products
SET price=700
WHERE product_id=2;

-- Latihan 2

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    amount INT NOT NULL CHECK (amount > 0)
);

INSERT INTO transactions(customer_id, amount)
VALUES (101,500),
       (101, 300),
       (102, 150);


SELECT t.customer_id,
       t.amount
FROM transactions t
JOIN
    (SELECT AVG(amount) AS average,
            customer_id
     FROM transactions
     GROUP BY transactions.customer_id) subq1 ON t.customer_id = subq1.customer_id
WHERE t.amount > subq1.average;