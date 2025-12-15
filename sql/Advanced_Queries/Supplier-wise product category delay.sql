SELECT s.supplier_name, p.category, AVG(e.delay_days) AS avg_delay
FROM suppliers s
JOIN supply_chain_events e ON s.supplier_id = e.supplier_id
JOIN products p ON e.product_id = p.product_id
GROUP BY s.supplier_name, p.category
ORDER BY avg_delay DESC;
