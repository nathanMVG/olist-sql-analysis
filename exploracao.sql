-- 10 pedidos entregues mais recentes
SELECT order_id, order_purchase_timestamp FROM orders
WHERE order_status = 'delivered'
ORDER BY order_purchase_timestamp DESC
LIMIT 10;

-- 5 estados com mais clientes únicos
SELECT customer_state, COUNT(DISTINCT customer_unique_id) AS quantidade
FROM customers
GROUP BY customer_state
ORDER BY quantidade DESC
LIMIT 5;

-- Estados com mais de 1.000 pedidos entregues
SELECT c.customer_state, COUNT(*) AS qtd
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
HAVING COUNT(*) > 1000
ORDER BY qtd DESC;