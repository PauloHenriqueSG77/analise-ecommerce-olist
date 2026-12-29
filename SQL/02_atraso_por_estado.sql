SELECT
    c.customer_state AS estado,
    COUNT(*) AS pedidos,
    ROUND(100.0 * AVG(CASE WHEN DATE(p.order_delivered_customer_date) > DATE(p.order_estimated_delivery_date)
                           THEN 1 ELSE 0 END), 2) AS taxa_atraso_pct
FROM pedidos p
JOIN clientes c ON c.customer_id = p.customer_id
WHERE p.order_status = 'delivered'
  AND p.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 300
ORDER BY taxa_atraso_pct DESC
LIMIT 10;