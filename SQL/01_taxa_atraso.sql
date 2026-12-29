SELECT
    COUNT(*) AS total_entregues,
    SUM(CASE WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)
             THEN 1 ELSE 0 END) AS atrasados,
    ROUND(100.0 * AVG(CASE WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)
                           THEN 1 ELSE 0 END), 2) AS taxa_atraso_pct
FROM pedidos
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;