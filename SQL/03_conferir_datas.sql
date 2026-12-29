SELECT order_delivered_customer_date, order_estimated_delivery_date
FROM pedidos
WHERE order_status = 'delivered'
LIMIT 5;
