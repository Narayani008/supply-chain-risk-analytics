SELECT p.product_name, AVG(e.delay_days) AS avg_delay, SUM(d.demand_units) AS total_demand
FROM products p
JOIN supply_chain_events e ON p.product_id = e.product_id
JOIN sales_demand d ON p.product_id = d.product_id
GROUP BY p.product_name
ORDER BY total_demand DESC;
