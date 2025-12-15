SELECT s.supplier_name, s.reliability_score, AVG(e.delay_days) AS avg_delay
FROM suppliers s
JOIN supply_chain_events e ON s.supplier_id = e.supplier_id
GROUP BY s.supplier_name, s.reliability_score
ORDER BY avg_delay DESC;
