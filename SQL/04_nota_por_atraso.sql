WITH avaliacao_unica AS (
    SELECT order_id, review_score,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY rowid) AS ordem
    FROM avaliacoes
)
SELECT
    CASE WHEN DATE(p.order_delivered_customer_date) > DATE(p.order_estimated_delivery_date)
         THEN 'atrasado' ELSE 'no prazo' END AS situacao,
    COUNT(*) AS pedidos,
    ROUND(AVG(a.review_score), 2) AS nota_media
FROM pedidos p
JOIN avaliacao_unica a ON a.order_id = p.order_id AND a.ordem = 1
WHERE p.order_status = 'delivered'
  AND p.order_delivered_customer_date IS NOT NULL
GROUP BY situacao;