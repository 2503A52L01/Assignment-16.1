-- E-commerce Queries

-- 1. Retrieve all orders by a user (replace ? with user_id)
SELECT * FROM Orders WHERE user_id = ?;

-- 2. Find the most purchased product
SELECT p.product_id, p.name, SUM(od.quantity) AS total_quantity
FROM OrderDetails od
JOIN Products p ON od.product_id = p.product_id
GROUP BY od.product_id, p.name
ORDER BY total_quantity DESC
LIMIT 1;

-- 3. Calculate total revenue in a given month (replace ? with 'YYYY-MM')
SELECT SUM(od.quantity * p.price) AS total_revenue
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
WHERE strftime('%Y-%m', o.order_date) = ?;
