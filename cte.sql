-- Latihan CTE 1

CREATE TABLE sales (sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0), 
    price_per_unit FLOAT NOT NULL CHECK (price_per_unit > 0.00), 
    sale_date TIMESTAMP NOT NULL
);


INSERT INTO sales (customer_id, product, quantity, price_per_unit, sale_date)
VALUES (101, 'Keyboard', 2, 25.00, '2024-04-01'),
       (102, 'Mouse', 1, 15.00, '2024-04-01'),
       (101, 'Monitor', 1, 200.00, '2024-04-02'),
       (103, 'Keyboard', 1, 25.00, '2024-04-02'),
       (101, 'Mouse', 3, 15.00, '2024-04-03');

WITH customer_recap AS
    (SELECT SUM(quantity * price_per_unit) AS "total_pembelian",
            customer_id
     FROM sales
     GROUP BY customer_id)
SELECT customer_id
FROM customer_recap
WHERE total_pembelian > 30;

WITH products_recap AS (
    SELECT COUNT(*) AS "total_terjual", product
    FROM sales
    GROUP BY product
)
SELECT product, total_terjual
FROM products_recap
WHERE total_terjual = 1;

-- Latihan CTE 2

CREATE TABLE products_cte_exercise (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

CREATE TABLE sales_cte_exercise (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products_cte_exercise(id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO products_cte_exercise (name, price)
VALUES ('Laptop', 1000), ('Phone', 600), ('Tablet', 400);

INSERT INTO sales_cte_exercise (product_id, quantity)
VALUES (1, 5), (2, 10), (3, 7), (1, 3);

WITH products_cte_recap AS (
    SELECT SUM(sce.quantity) AS "total_penjualan", pce.name 
    FROM sales_cte_exercise sce
    JOIN products_cte_exercise pce ON sce.product_id = pce.id
    GROUP BY pce.name
)
SELECT name, total_penjualan
FROM products_cte_recap
WHERE total_penjualan > 7;