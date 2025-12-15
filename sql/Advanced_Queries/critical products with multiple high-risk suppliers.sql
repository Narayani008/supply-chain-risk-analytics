SELECT p.product_name, COUNT(DISTINCT s.supplier_id) AS high_risk_suppliers
FROM products p
JOIN supply_chain_events e ON p.product_id = e.product_id
JOIN suppliers s ON e.supplier_id = s.supplier_id
JOIN risk_scores rs ON s.supplier_id = rs.supplier_id
WHERE rs.risk_level = 'HIGH'
GROUP BY p.product_name
HAVING high_risk_suppliers > 1
ORDER BY high_risk_suppliers DESC;
