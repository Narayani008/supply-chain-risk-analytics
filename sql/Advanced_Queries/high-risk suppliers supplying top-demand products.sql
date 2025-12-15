SELECT s.supplier_name, rs.risk_level, p.product_name, SUM(d.demand_units) AS total_demand
FROM suppliers s
JOIN risk_scores rs ON s.supplier_id = rs.supplier_id
JOIN supply_chain_events e ON s.supplier_id = e.supplier_id
JOIN products p ON e.product_id = p.product_id
JOIN sales_demand d ON p.product_id = d.product_id
WHERE rs.risk_level = 'HIGH'
GROUP BY s.supplier_name, p.product_name, rs.risk_level
ORDER BY total_demand DESC
LIMIT 5;
