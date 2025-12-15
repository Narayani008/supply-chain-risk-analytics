SELECT risk_level, COUNT(*) * 100.0 / (SELECT COUNT(*) FROM suppliers) AS percentage
FROM risk_scores
GROUP BY risk_level;
