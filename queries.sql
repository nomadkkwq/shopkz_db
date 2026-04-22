-- 1
SELECT * FROM products;

-- 2
SELECT name FROM categories;

-- 3
SELECT * FROM products ORDER BY price DESC LIMIT 1;

-- 4
SELECT * FROM products ORDER BY price ASC LIMIT 1;

-- 5
SELECT * FROM products WHERE price > 50000;

-- 6
SELECT * FROM sales ORDER BY sale_date LIMIT 10;

-- 7
SELECT * FROM sales WHERE quantity > 3;

-- 8
SELECT * FROM sales WHERE total_amount > 100000;

-- 9
SELECT * FROM products WHERE name ILIKE '%Книга%';

-- 10
SELECT * FROM sales WHERE DATE(sale_date) = '2023-05-15';

-- 11
SELECT COUNT(*) FROM categories;

-- 12
SELECT COUNT(*) FROM products;

-- 13
SELECT AVG(price) FROM products;

-- 14
SELECT SUM(total_amount) FROM sales;

-- 15
SELECT MAX(total_amount) FROM sales;

-- 16
SELECT MIN(total_amount) FROM sales;

-- 17
SELECT SUM(quantity) FROM sales;

-- 18
SELECT product_id, SUM(quantity) FROM sales GROUP BY product_id;

-- 19
SELECT product_id, SUM(total_amount) FROM sales GROUP BY product_id;

-- 20
SELECT product_id 
FROM sales 
GROUP BY product_id 
HAVING SUM(total_amount) > 1000000;

-- 21
SELECT DATE(sale_date), COUNT(*) 
FROM sales 
GROUP BY DATE(sale_date);

-- 22
SELECT DATE(sale_date), SUM(total_amount) AS revenue
FROM sales
GROUP BY DATE(sale_date)
ORDER BY revenue DESC
LIMIT 1;

-- 23
SELECT p.name, c.name
FROM products p
JOIN categories c ON p.category_id = c.category_id;

-- 24
SELECT s.sale_id, p.name, s.sale_date, s.quantity, s.total_amount
FROM sales s
JOIN products p ON s.product_id = p.product_id;

-- 25
SELECT c.name, SUM(s.total_amount)
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN sales s ON p.product_id = s.product_id
GROUP BY c.name;

-- 26
SELECT c.name, AVG(s.total_amount) AS avg_check
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN sales s ON p.product_id = s.product_id
GROUP BY c.name
ORDER BY avg_check DESC
LIMIT 1;

-- 27
SELECT s.sale_date, p.name, c.name, s.total_amount
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id;

-- 28
SELECT p.name
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.product_id IS NULL;

-- 29
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- 30
SELECT p.name, c.name, SUM(s.total_amount) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY p.name, c.name
ORDER BY revenue DESC
LIMIT 3;    