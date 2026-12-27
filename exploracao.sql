-- Top 10 estados por receita
-- Receita = soma de price de pedidos entregues, sem frete
SELECT c.customer_state AS estado,
       SUM(i.price) AS receita,
       COUNT(DISTINCT i.order_id) AS numero_pedidos
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY receita DESC
LIMIT 10;

-- Nota média por status do pedido
-- Status com poucas avaliações não têm média confiável
SELECT o.order_status,
       COUNT(*) AS qtd,
       ROUND(AVG(r.review_score), 2) AS nota_media
FROM orders AS o
JOIN reviews AS r ON o.order_id = r.order_id
GROUP BY o.order_status
ORDER BY qtd DESC;

-- Pedidos com mais de 1 item (todos os status, sem frete)
SELECT order_id,
       COUNT(*) AS qtd_itens,
       SUM(price) AS valor_total
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Distribuição das avaliações
-- boa: 4 e 5 | neutra: 3 | ruim: 1 e 2
SELECT
    CASE
        WHEN review_score >= 4 THEN 'boa'
        WHEN review_score = 3 THEN 'neutra'
        WHEN review_score < 3 THEN 'ruim'
        ELSE 'sem nota'
    END AS classificacao,
    COUNT(*) AS qtd
FROM reviews
GROUP BY classificacao
ORDER BY qtd DESC;

-- Pedidos sem avaliação
SELECT COUNT(*) AS pedidos_sem_avaliacao
FROM orders AS o
LEFT JOIN reviews AS r ON o.order_id = r.order_id
WHERE r.order_id IS NULL;

-- Pedidos sem data de entrega, por status
-- Atenção: 8 'delivered' sem data; excluir da análise de atrasos
SELECT order_status, COUNT(*) AS qtd_sem_data_entrega
FROM orders
WHERE order_delivered_customer_date IS NULL
   OR order_delivered_customer_date = ''
GROUP BY order_status
ORDER BY qtd_sem_data_entrega DESC;

-- Período dos dados
SELECT MIN(order_purchase_timestamp) AS primeira_compra,
       MAX(order_purchase_timestamp) AS ultima_compra
FROM orders;

-- Categorias e produtos sem categoria
SELECT COUNT(DISTINCT product_category_name) AS qtd_categorias
FROM products
WHERE product_category_name != '';

SELECT COUNT(*) AS produtos_sem_categoria
FROM products
WHERE product_category_name IS NULL OR product_category_name = '';

-- Pedidos com mais de uma avaliação
SELECT COUNT(*) AS pedidos_com_multiplas_avaliacoes
FROM (
    SELECT order_id
    FROM reviews
    GROUP BY order_id
    HAVING COUNT(*) > 1
);