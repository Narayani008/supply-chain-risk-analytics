INSERT INTO risk_scores (supplier_id, risk_level)
SELECT
    s.supplier_id,
    CASE
        WHEN AVG(e.delay_days) >= 10 THEN 'HIGH'
        WHEN AVG(e.delay_days) BETWEEN 5 AND 9 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS risk_level
FROM suppliers s
JOIN supply_chain_events e
    ON s.supplier_id = e.supplier_id
GROUP BY s.supplier_id;
