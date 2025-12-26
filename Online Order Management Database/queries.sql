-- Orders with customer names
SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Products in each order
SELECT o.order_id, p.product_name, i.quantity
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
JOIN products p ON i.product_id = p.product_id;

-- Total items per order
SELECT o.order_id, SUM(i.quantity) AS total_items
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
GROUP BY o.order_id;

-- All products with stock
SELECT product_name, stock FROM products;
