INSERT INTO products (name, price)
SELECT * FROM (VALUES ('Laptop stand', 39.00), ('USB-C hub', 24.50), ('Desk lamp', 55.00), ('Mechanical keyboard', 89.00)) AS v(name, price)
WHERE NOT EXISTS (SELECT 1 FROM products);
