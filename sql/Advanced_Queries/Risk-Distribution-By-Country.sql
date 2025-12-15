SELECT s.country, rs.risk_level, COUNT(*) AS supplier_count
FROM suppliers s
JOIN risk_scores rs ON s.supplier_id = rs.supplier_id
GROUP BY s.country, rs.risk_level
ORDER BY s.country;
