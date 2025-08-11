USE task5db;

-- INNER JOIN: only matching rows
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

-- LEFT JOIN: all customers, matching orders if any
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id;

-- RIGHT JOIN: all orders, matching customers if any
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o
    ON c.customer_id = o.customer_id;

-- FULL OUTER JOIN: MySQL doesn't have it directly, so use UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o
    ON c.customer_id = o.customer_id;
