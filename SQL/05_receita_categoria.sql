-- Receita por categoria: cruza itens (preço) com produtos (categoria)
-- Itens sem categoria ficam fora do ranking, igual ao Pandas (1.603 itens)
SELECT
    p.product_category_name AS categoria,
    ROUND(SUM(i.price), 2) AS receita,
    COUNT(*) AS itens,
    ROUND(AVG(i.price), 2) AS ticket_medio
FROM itens i
JOIN produtos p ON p.product_id = i.product_id
WHERE p.product_category_name IS NOT NULL
GROUP BY p.product_category_name
ORDER BY receita DESC
LIMIT 10;
