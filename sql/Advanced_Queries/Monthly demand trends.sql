SELECT p.product_name, d.month, SUM(d.demand_units) AS monthly_demand
FROM sales_demand d
JOIN products p ON d.product_id = p.product_id
GROUP BY p.product_name, d.month
ORDER BY monthly_demand DESC
LIMIT 10;
